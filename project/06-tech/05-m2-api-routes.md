# M2 — API trajets

**Statut :** code prêt — seed + test à faire  
**Endpoint :** `POST /routes`

## Body

```json
{
  "lat": 5.336,
  "lng": -4.085,
  "destination": "Plateau"
}
```

(Exemple : près de Yopougon Siporex → Plateau)

## Réponse

Jusqu’à 2–3 `options` avec `steps`, `label`, `label_badge` (`fiable` / `à confirmer`), règle D38.

## Setup test

1. Neon SQL Editor → `apps/api/sql/003_seed_demo.sql`
2. Redémarrer API : `npm run dev`
3. Tester (PowerShell) :

```powershell
Invoke-RestMethod -Method POST -Uri http://localhost:3000/routes -ContentType "application/json" -Body '{"lat":5.336,"lng":-4.085,"destination":"Plateau"}'
```
