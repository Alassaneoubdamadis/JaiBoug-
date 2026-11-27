# M4–M5 — Détail + guidage

**Statut :** code livré — à tester sur device  
**Date :** 2026-11-23

## Flux

Home → liste E4 → **détail E5** (`C’est parti`) → **guidage E6** (MapLibre + étapes) → alertes → **arrivée E8**

## Fichiers

- `lib/screens/detail_screen.dart`
- `lib/screens/guidance_screen.dart`
- `lib/screens/arrived_screen.dart`
- `lib/models/route_models.dart`
- API : coords `from_lat/lng` + `to_lat/lng` sur chaque step

## Alertes (D40)

- Approche ≤ 400 m
- Maintenant ≤ 90 m  
(sur étapes hors marche, si coords présentes)

## Carte

Style démo MapLibre (`demotiles.maplibre.org`) — tuiles prod à brancher plus tard (budget).
