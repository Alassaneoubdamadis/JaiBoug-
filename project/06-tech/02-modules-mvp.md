# Modules MVP — draft à valider

**Date :** 2026-11-23  
**Principe :** petits modules, un livrable testable à la fois (solo).

| # | Module | Contenu | Dépend |
|---|---|---|---|
| M0 | Monorepo + Neon | Dossiers `apps/mobile`, `apps/api`, `.env.example`, connexion DB | — |
| M1 | Schéma data | Arrêts, lignes, segments, score confiance (PostGIS) | M0 |
| M2 | API trajets | `POST /routes` → 2–3 options (règle D38) | M1 |
| M3 | App shell Flutter | Onboarding E1 + Home E2 (GPS + destination) | M0 |
| M4 | Liste + détail | E4 / E5 branchés API | M2, M3 |
| M5 | Guidage | E6 carte MapLibre + étapes + alertes E7/E8 | M4 |
| M6 | Offline léger | Cache étapes trajet lancé (P1) | M5 |
| M7 | Compte léger | Accès testeurs (P1) | M3 |

**Ordre recommandé :** M0 → M1 → M3 (en parallèle de M2) → M4 → M5 → M6/M7.
