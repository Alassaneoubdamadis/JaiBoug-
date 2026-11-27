-- Plus de lieux Abidjan pour l’autocomplétion (approximatif)
INSERT INTO stops (id, name, aliases, geom, confidence, status) VALUES
  ('11111111-1111-1111-1111-111111111105', 'Marcory Zone 4', ARRAY['Marcory','Zone 4'], ST_SetSRID(ST_MakePoint(-3.993, 5.292), 4326)::geography, 75, 'confirmed'),
  ('11111111-1111-1111-1111-111111111106', 'Treichville Gare', ARRAY['Treichville','Gare Treichville'], ST_SetSRID(ST_MakePoint(-4.008, 5.304), 4326)::geography, 80, 'confirmed'),
  ('11111111-1111-1111-1111-111111111107', 'Abobo Gare', ARRAY['Abobo'], ST_SetSRID(ST_MakePoint(-4.016, 5.416), 4326)::geography, 70, 'confirmed'),
  ('11111111-1111-1111-1111-111111111108', 'Cocody Deux Plateaux', ARRAY['Deux Plateaux','2 Plateaux'], ST_SetSRID(ST_MakePoint(-3.998, 5.360), 4326)::geography, 78, 'confirmed'),
  ('11111111-1111-1111-1111-111111111109', 'Riviera Palmeraie', ARRAY['Riviera','Palmeraie'], ST_SetSRID(ST_MakePoint(-3.960, 5.355), 4326)::geography, 72, 'confirmed'),
  ('11111111-1111-1111-1111-111111111110', 'Yopougon Sicogi', ARRAY['Sicogi'], ST_SetSRID(ST_MakePoint(-4.095, 5.345), 4326)::geography, 74, 'confirmed')
ON CONFLICT (id) DO NOTHING;

-- Segments simples vers Plateau / Adjamé pour démo
INSERT INTO route_segments (from_stop_id, to_stop_id, line_id, mode, duration_s, confidence, status)
SELECT v.from_stop_id, v.to_stop_id, NULL::uuid, v.mode, v.duration_s, v.confidence, v.status
FROM (VALUES
  ('11111111-1111-1111-1111-111111111106'::uuid, '11111111-1111-1111-1111-111111111103'::uuid, 'gbaka', 900, 80, 'confirmed'),
  ('11111111-1111-1111-1111-111111111105'::uuid, '11111111-1111-1111-1111-111111111103'::uuid, 'wororo', 1500, 75, 'confirmed'),
  ('11111111-1111-1111-1111-111111111108'::uuid, '11111111-1111-1111-1111-111111111102'::uuid, 'gbaka', 1200, 78, 'confirmed'),
  ('11111111-1111-1111-1111-111111111107'::uuid, '11111111-1111-1111-1111-111111111102'::uuid, 'gbaka', 1800, 70, 'confirmed'),
  ('11111111-1111-1111-1111-111111111109'::uuid, '11111111-1111-1111-1111-111111111103'::uuid, 'wororo', 1600, 72, 'confirmed'),
  ('11111111-1111-1111-1111-111111111110'::uuid, '11111111-1111-1111-1111-111111111102'::uuid, 'wororo', 2000, 74, 'confirmed'),
  ('11111111-1111-1111-1111-111111111103'::uuid, '11111111-1111-1111-1111-111111111108'::uuid, 'gbaka', 1300, 78, 'confirmed')
) AS v(from_stop_id, to_stop_id, mode, duration_s, confidence, status)
WHERE NOT EXISTS (
  SELECT 1 FROM route_segments r
  WHERE r.from_stop_id = v.from_stop_id AND r.to_stop_id = v.to_stop_id AND r.mode = v.mode
);
