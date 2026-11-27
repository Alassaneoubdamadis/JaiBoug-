/**
 * Recherche d'itinéraires MVP (M2).
 * Règles : D37 (2–3 options) · D38 (à confirmer seulement si aucune fiable).
 */

const RELIABLE_MIN = 70;

export async function findRoutes(
  pool,
  { lat, lng, destination, destLat, destLng, limit = 3 }
) {
  if (!pool) {
    throw Object.assign(new Error("DATABASE_URL missing"), { statusCode: 503 });
  }
  if (typeof lat !== "number" || typeof lng !== "number") {
    throw Object.assign(new Error("lat et lng requis"), { statusCode: 400 });
  }

  const hasText = Boolean(destination?.trim());
  const hasPoint =
    typeof destLat === "number" &&
    typeof destLng === "number" &&
    !Number.isNaN(destLat) &&
    !Number.isNaN(destLng);

  if (!hasText && !hasPoint) {
    throw Object.assign(
      new Error("destination (texte) ou destLat/destLng requis"),
      { statusCode: 400 }
    );
  }

  const originStop = await nearestStop(pool, lng, lat);
  if (!originStop) {
    return {
      origin: null,
      destination: destination?.trim() || null,
      options: [],
      note: "Aucun arrêt en base.",
    };
  }

  let destStops = [];
  let destLabel = destination?.trim() || "";

  if (hasPoint) {
    const near = await nearestStop(pool, destLng, destLat);
    if (near) {
      destStops = [near];
      destLabel = near.name;
    }
  } else {
    destStops = await searchStops(pool, destLabel);
  }

  if (!destStops.length) {
    return {
      origin: originStop,
      destination: destLabel || "Point choisi",
      options: [],
      note: hasPoint
        ? "Aucun arrêt proche de ce point sur la carte."
        : "Destination introuvable. Essaie Plateau, Adjamé, ou choisis sur la carte.",
    };
  }

  const dest = destLabel || destStops[0].name;

  const targetIds = new Set(destStops.map((s) => s.id));
  const paths = await enumeratePaths(pool, originStop.id, targetIds, 4);

  const enriched = [];
  for (const path of paths) {
    const option = await hydratePath(pool, path);
    if (option) enriched.push(option);
  }

  enriched.sort((a, b) => {
    if (a.reliable !== b.reliable) return a.reliable ? -1 : 1;
    if (a.transfers !== b.transfers) return a.transfers - b.transfers;
    return a.duration_s - b.duration_s;
  });

  const reliable = enriched.filter((o) => o.reliable);
  let picked = reliable.slice(0, limit);
  if (!picked.length) {
    picked = enriched.slice(0, limit).map((o) => ({
      ...o,
      label_badge: "à confirmer",
    }));
  } else {
    picked = picked.map((o, i) => ({
      ...o,
      label:
        i === 0
          ? "Plus simple"
          : o.transfers === Math.min(...picked.map((p) => p.transfers))
            ? "Moins de changes"
            : "Plus rapide (estim.)",
    }));
  }

  // Labels si fiables : simple / moins de changes / rapide
  if (reliable.length) {
    const byTransfers = [...picked].sort((a, b) => a.transfers - b.transfers);
    const byDuration = [...picked].sort((a, b) => a.duration_s - b.duration_s);
    picked = picked.map((o) => {
      let label = "Option";
      if (o.id === byTransfers[0]?.id) label = "Moins de changes";
      if (o.id === byDuration[0]?.id) label = "Plus rapide (estim.)";
      if (o === picked[0]) label = "Plus simple";
      return { ...o, label, label_badge: o.reliable ? "fiable" : "à confirmer" };
    });
  }

  return {
    origin: originStop,
    destination: dest,
    destination_matches: destStops.slice(0, 5),
    options: picked.slice(0, limit),
  };
}

export async function nearestStop(pool, lng, lat) {
  const { rows } = await pool.query(
    `select id, name, confidence, status,
            ST_Y(geom::geometry) as lat, ST_X(geom::geometry) as lng,
            ST_Distance(geom, ST_SetSRID(ST_MakePoint($1, $2), 4326)::geography) as dist_m
     from stops
     where status <> 'deprecated'
     order by ST_Distance(geom, ST_SetSRID(ST_MakePoint($1, $2), 4326)::geography)
     limit 1`,
    [lng, lat]
  );
  return rows[0] || null;
}

export async function searchStops(pool, q, { limit = 8 } = {}) {
  const query = (q || "").trim();
  if (query.length < 1) return [];

  const { rows } = await pool.query(
    `select id, name, aliases, confidence, status,
            ST_Y(geom::geometry) as lat, ST_X(geom::geometry) as lng
     from stops
     where status <> 'deprecated'
       and (
         name ilike '%' || $1 || '%'
         or exists (select 1 from unnest(aliases) a where a ilike '%' || $1 || '%')
       )
     order by
       case when name ilike $1 || '%' then 0 else 1 end,
       confidence desc,
       name asc
     limit $2`,
    [query, limit]
  );
  return rows;
}

async function enumeratePaths(pool, originId, targetIds, maxDepth) {
  const { rows: edges } = await pool.query(
    `select id, from_stop_id, to_stop_id, line_id, mode, duration_s, confidence, status
     from route_segments
     where status <> 'deprecated'`
  );

  const adj = new Map();
  for (const e of edges) {
    if (!adj.has(e.from_stop_id)) adj.set(e.from_stop_id, []);
    adj.get(e.from_stop_id).push(e);
  }

  const found = [];
  const queue = [{ stopId: originId, path: [], visited: new Set([originId]) }];

  while (queue.length && found.length < 20) {
    const cur = queue.shift();
    if (cur.path.length > 0 && targetIds.has(cur.stopId)) {
      found.push(cur.path);
      continue;
    }
    if (cur.path.length >= maxDepth) continue;
    for (const edge of adj.get(cur.stopId) || []) {
      if (cur.visited.has(edge.to_stop_id)) continue;
      const visited = new Set(cur.visited);
      visited.add(edge.to_stop_id);
      queue.push({
        stopId: edge.to_stop_id,
        path: [...cur.path, edge],
        visited,
      });
    }
  }
  return found;
}

async function hydratePath(pool, edges) {
  if (!edges.length) return null;

  const lineIds = [...new Set(edges.map((e) => e.line_id).filter(Boolean))];
  let linesById = {};
  if (lineIds.length) {
    const { rows } = await pool.query(
      `select id, name, mode, headsign, cues, confidence from lines where id = any($1::uuid[])`,
      [lineIds]
    );
    linesById = Object.fromEntries(rows.map((r) => [r.id, r]));
  }

  const stopIds = [
    edges[0].from_stop_id,
    ...edges.map((e) => e.to_stop_id),
  ];
  const { rows: stops } = await pool.query(
    `select id, name,
            ST_Y(geom::geometry) as lat, ST_X(geom::geometry) as lng
     from stops where id = any($1::uuid[])`,
    [stopIds]
  );
  const stopsById = Object.fromEntries(stops.map((s) => [s.id, s]));

  const steps = edges.map((e, i) => {
    const line = e.line_id ? linesById[e.line_id] : null;
    const fromStop = stopsById[e.from_stop_id];
    const toStop = stopsById[e.to_stop_id];
    return {
      index: i + 1,
      mode: e.mode,
      from: fromStop?.name,
      to: toStop?.name,
      from_lat: fromStop?.lat != null ? Number(fromStop.lat) : null,
      from_lng: fromStop?.lng != null ? Number(fromStop.lng) : null,
      to_lat: toStop?.lat != null ? Number(toStop.lat) : null,
      to_lng: toStop?.lng != null ? Number(toStop.lng) : null,
      line: line?.name || null,
      headsign: line?.headsign || null,
      cues: line?.cues || null,
      duration_s: e.duration_s,
      confidence: Math.min(e.confidence, line?.confidence ?? e.confidence),
    };
  });

  const minConf = Math.min(...steps.map((s) => s.confidence));
  const duration_s = steps.reduce((a, s) => a + (s.duration_s || 0), 0);
  const transfers = Math.max(0, edges.filter((e) => e.mode !== "marche").length - 1);

  return {
    id: edges.map((e) => e.id).join("_"),
    transfers,
    duration_s,
    confidence: minConf,
    reliable: minConf >= RELIABLE_MIN && edges.every((e) => e.status === "confirmed"),
    steps,
  };
}
