-- M1 : schéma mobilité MVP (PostGIS requis)
CREATE EXTENSION IF NOT EXISTS postgis;

-- Modes : wororo | gbaka | marche | sotra
CREATE TABLE IF NOT EXISTS stops (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name          text NOT NULL,
  aliases       text[] DEFAULT '{}',
  geom          geography(Point, 4326) NOT NULL,
  confidence    smallint NOT NULL DEFAULT 50 CHECK (confidence BETWEEN 0 AND 100),
  status        text NOT NULL DEFAULT 'draft'
                CHECK (status IN ('draft', 'confirmed', 'deprecated')),
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS stops_geom_idx ON stops USING gist (geom);
CREATE INDEX IF NOT EXISTS stops_name_idx ON stops (name);

CREATE TABLE IF NOT EXISTS lines (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  code          text,
  name          text NOT NULL,
  mode          text NOT NULL
                CHECK (mode IN ('wororo', 'gbaka', 'marche', 'sotra')),
  headsign      text,
  cues          text,
  confidence    smallint NOT NULL DEFAULT 50 CHECK (confidence BETWEEN 0 AND 100),
  status        text NOT NULL DEFAULT 'draft'
                CHECK (status IN ('draft', 'confirmed', 'deprecated')),
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS lines_mode_idx ON lines (mode);

CREATE TABLE IF NOT EXISTS line_stops (
  line_id       uuid NOT NULL REFERENCES lines(id) ON DELETE CASCADE,
  stop_id       uuid NOT NULL REFERENCES stops(id) ON DELETE CASCADE,
  sequence      integer NOT NULL CHECK (sequence >= 0),
  PRIMARY KEY (line_id, stop_id, sequence)
);

CREATE TABLE IF NOT EXISTS route_segments (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  from_stop_id  uuid NOT NULL REFERENCES stops(id),
  to_stop_id    uuid NOT NULL REFERENCES stops(id),
  line_id       uuid REFERENCES lines(id) ON DELETE SET NULL,
  mode          text NOT NULL
                CHECK (mode IN ('wororo', 'gbaka', 'marche', 'sotra')),
  geom          geography(LineString, 4326),
  duration_s    integer,
  confidence    smallint NOT NULL DEFAULT 50 CHECK (confidence BETWEEN 0 AND 100),
  status        text NOT NULL DEFAULT 'draft'
                CHECK (status IN ('draft', 'confirmed', 'deprecated')),
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS route_segments_geom_idx ON route_segments USING gist (geom);
CREATE INDEX IF NOT EXISTS route_segments_ends_idx ON route_segments (from_stop_id, to_stop_id);

COMMENT ON COLUMN stops.confidence IS '0-100 ; affichage public selon règle D38';
COMMENT ON COLUMN lines.cues IS 'Indices texte pour monter (panneau, cri, etc.)';
