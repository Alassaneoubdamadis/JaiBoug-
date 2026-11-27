-- Seed démo Abidjan (corridor fictif / approximatif) — à remplacer par données terrain
-- Coords approximatives WGS84

INSERT INTO stops (id, name, aliases, geom, confidence, status) VALUES
  ('11111111-1111-1111-1111-111111111101', 'Yopougon Siporex', ARRAY['Siporex'], ST_SetSRID(ST_MakePoint(-4.085, 5.336), 4326)::geography, 80, 'confirmed'),
  ('11111111-1111-1111-1111-111111111102', 'Adjamé Gare', ARRAY['Adjamé','Gare Adjamé'], ST_SetSRID(ST_MakePoint(-4.023, 5.353), 4326)::geography, 85, 'confirmed'),
  ('11111111-1111-1111-1111-111111111103', 'Plateau Lagune', ARRAY['Plateau'], ST_SetSRID(ST_MakePoint(-4.027, 5.320), 4326)::geography, 90, 'confirmed'),
  ('11111111-1111-1111-1111-111111111104', 'Cocody Angré', ARRAY['Angré'], ST_SetSRID(ST_MakePoint(-3.986, 5.392), 4326)::geography, 70, 'draft')
ON CONFLICT (id) DO NOTHING;

INSERT INTO lines (id, code, name, mode, headsign, cues, confidence, status) VALUES
  ('22222222-2222-2222-2222-222222222201', 'W-YP-ADJ', 'Wôrô Yopougon → Adjamé', 'wororo', 'Adjamé', 'Cri « Adjamé », panneau avant', 80, 'confirmed'),
  ('22222222-2222-2222-2222-222222222202', 'G-ADJ-PLT', 'Gbaka Adjamé → Plateau', 'gbaka', 'Plateau', 'Destination affichée Plateau', 85, 'confirmed'),
  ('22222222-2222-2222-2222-222222222203', 'S-ADJ-ANG', 'SOTRA Adjamé → Angré', 'sotra', 'Angré', 'Ligne SOTRA — vérifier numéro affiché', 55, 'draft')
ON CONFLICT (id) DO NOTHING;

INSERT INTO line_stops (line_id, stop_id, sequence) VALUES
  ('22222222-2222-2222-2222-222222222201', '11111111-1111-1111-1111-111111111101', 0),
  ('22222222-2222-2222-2222-222222222201', '11111111-1111-1111-1111-111111111102', 1),
  ('22222222-2222-2222-2222-222222222202', '11111111-1111-1111-1111-111111111102', 0),
  ('22222222-2222-2222-2222-222222222202', '11111111-1111-1111-1111-111111111103', 1),
  ('22222222-2222-2222-2222-222222222203', '11111111-1111-1111-1111-111111111102', 0),
  ('22222222-2222-2222-2222-222222222203', '11111111-1111-1111-1111-111111111104', 1)
ON CONFLICT DO NOTHING;

INSERT INTO route_segments (from_stop_id, to_stop_id, line_id, mode, duration_s, confidence, status)
SELECT * FROM (VALUES
  ('11111111-1111-1111-1111-111111111101'::uuid, '11111111-1111-1111-1111-111111111102'::uuid, '22222222-2222-2222-2222-222222222201'::uuid, 'wororo', 2400, 80, 'confirmed'),
  ('11111111-1111-1111-1111-111111111102'::uuid, '11111111-1111-1111-1111-111111111103'::uuid, '22222222-2222-2222-2222-222222222202'::uuid, 'gbaka', 1200, 85, 'confirmed'),
  ('11111111-1111-1111-1111-111111111102'::uuid, '11111111-1111-1111-1111-111111111104'::uuid, '22222222-2222-2222-2222-222222222203'::uuid, 'sotra', 1800, 55, 'draft'),
  ('11111111-1111-1111-1111-111111111102'::uuid, '11111111-1111-1111-1111-111111111103'::uuid, NULL::uuid, 'marche', 900, 90, 'confirmed')
) AS v(from_stop_id, to_stop_id, line_id, mode, duration_s, confidence, status)
WHERE NOT EXISTS (SELECT 1 FROM route_segments LIMIT 1);
