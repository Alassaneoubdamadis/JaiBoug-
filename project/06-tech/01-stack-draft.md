# Stack JaiBougé — à valider

**Date :** 2026-11-23  
**Statut :** validée — 2026-11-23 (D60)  
**Décisions :** D55–D59

| Couche | Choix |
|---|---|
| Mobile | **Flutter** — Android prioritaire |
| Backend | **Fastify** (Node) — local d’abord |
| DB | **Neon** (Postgres + PostGIS) |
| Cartes | **MapLibre** |
| Hébergement API | Local au démarrage → cloud ensuite |

## Hors stack MVP

- NestJS (écarté)  
- Google Maps (écarté pour le coût)  
- OpenTripPlanner (plus tard si graphe trop lourd)  
- Expo / RN (écarté — Flutter retenu)  
- Postgres 100 % Docker local (écarté — Neon retenu)

## Prochaine étape après validation

Découpage modules MVP → setup (`apps/mobile`, `apps/api`) + projet Neon.
