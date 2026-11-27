# JaiBougé

App mobile Abidjan — *Bouge sans te perdre.*

## Stack (D60)

- **Mobile :** Flutter (Android d’abord)
- **API :** Fastify
- **DB :** Neon (Postgres + PostGIS)
- **Cartes :** MapLibre

## Structure

```
apps/mobile   # Flutter
apps/api      # Fastify
project/      # Stratégie, produit, UX, tech docs
```

## Modules MVP

Voir `project/06-tech/02-modules-mvp.md` (M0 → M7).

## Setup rapide (M0)

1. Copier `.env.example` → `.env` et coller l’URL Neon.
2. API : `cd apps/api && npm install && npm run dev`
3. Mobile : `cd apps/mobile && flutter pub get && flutter run`

Maquettes HTML : `project/05-ux/maquettes/index.html`
