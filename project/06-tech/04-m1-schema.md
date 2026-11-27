# M1 — Schéma data

**Statut :** à appliquer sur Neon  
**Fichier SQL :** `apps/api/sql/002_schema_mvp.sql`

## Tables

| Table | Rôle |
|---|---|
| `stops` | Arrêts / points (Point 4326) + confidence |
| `lines` | Lignes wôrô / gbaka / SOTRA / marche + indices (`cues`) |
| `line_stops` | Ordre des arrêts sur une ligne |
| `route_segments` | Segments utilisables pour assembler un trajet |

## Statuts

`draft` · `confirmed` · `deprecated` — aligné scores / « à confirmer » (D38).

## Appliquer

Neon SQL Editor → coller tout `002_schema_mvp.sql` → Run.
