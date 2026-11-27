# Carte des écrans MVP — JaiBougé

**Date :** 2026-11-23  
**Statut :** validée — 2026-11-23 (D50)  
**Principe :** peu d’écrans, une action claire par écran (simplicité).

---

## Flux principal (P0)

```
[E0 Splash/accueil léger]
        ↓
[E1 Onboarding] (1ère fois seulement — plus guidé pour Ophélie)
        ↓
[E2 Home / Nouveau trajet]  ← GPS + champ destination
        ↓
[E3 Suggestions destination] (pendant saisie)
        ↓
[E4 Liste 2–3 itinéraires]
        ↓
[E5 Détail d’un itinéraire] → CTA « C’est parti »
        ↓
[E6 Guidage actif]  ← carte + étape texte + progression
        │
        ├─ état : marche vers arrêt
        ├─ état : monte (indices texte)
        ├─ état : en véhicule
        ├─ overlay : alerte approche
        └─ overlay : alerte « c’est maintenant »
        ↓
[E7 Correspondance] (si besoin — variante de E6)
        ↓
[E8 Arrivée]
```

## Écrans secondaires (P1)

| ID | Écran | Note |
|---|---|---|
| E9 | Mode offline / data faible | Bannière + étapes en cache |
| E10 | Paramètres / compte léger | Minimal |
| E11 | À propos / confiance des données | Pédagogie « à confirmer » |

## Hors Phase 3 MVP

Voix · « Je suis perdu » · photos véhicules · comparateur long

## Mapping CDC

| Écran | Exigences |
|---|---|
| E1 | F11 |
| E2–E3 | F01 |
| E4–E5 | F02, F03, F04, F08, F09 |
| E6–E7 | F05, F06, F07, F10 |
| E8 | succès trajet |
