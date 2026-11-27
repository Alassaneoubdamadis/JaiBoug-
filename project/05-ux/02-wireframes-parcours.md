# Wireframes basse fidélité — parcours critique

**Date :** 2026-11-23  
**Statut :** carte validée — wireframes à figer  
**Style :** structure seulement (pas de pixels / logo). Ton T1.

---

## E1 — Onboarding (2–3 écrans)

**E1a — Promesse**
```
┌─────────────────────────┐
│ JaiBougé                │
│                         │
│ Bouge sans te perdre.   │
│                         │
│ On t’accompagne jusqu’à │
│ destination, simplement.│
│                         │
│ [ Continuer ]           │
└─────────────────────────┘
```

**E1b — Comment ça marche**
```
┌─────────────────────────┐
│ 1. Dis où tu vas        │
│ 2. Choisis un trajet    │
│ 3. Suis les étapes      │
│    (on te prévient      │
│     pour descendre)     │
│                         │
│ [ Continuer ]           │
└─────────────────────────┘
```

**E1c — Permission GPS**
```
┌─────────────────────────┐
│ Pour te guider,         │
│ JaiBougé a besoin de    │
│ ta position.            │
│                         │
│ [ Autoriser ]           │
│ [ Plus tard ]           │
└─────────────────────────┘
```

---

## E2 — Home / Nouveau trajet

```
┌─────────────────────────┐
│ JaiBougé                │
│ Bouge sans te perdre.   │
├─────────────────────────┤
│                         │
│  Départ                 │
│  ● Ma position (GPS)    │
│  [Modifier si besoin]    │
│                         │
│  Destination            │
│  ┌───────────────────┐  │
│  │ Ex. Plateau, …    │  │
│  └───────────────────┘  │
│                         │
│  [ Voir les trajets ]   │
│                         │
└─────────────────────────┘
```

**Notes :** une seule CTA ; GPS par défaut ; pas de stats ni promos.

---

## E4 — 2–3 itinéraires

```
┌─────────────────────────┐
│ ← Trajets vers Plateau  │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ Plus simple         │ │
│ │ Wôrô → marche       │ │
│ │ ~2 étapes · fiable  │ │
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ Moins de changes    │ │
│ │ Gbaka direct        │ │
│ │ 1 étape · fiable    │ │
│ └─────────────────────┘ │
│ ┌─────────────────────┐ │
│ │ Plus rapide (estim.)│ │
│ │ SOTRA → wôrô        │ │
│ │ ⚠ à confirmer (*)   │ │
│ └─────────────────────┘ │
└─────────────────────────┘
(*) seulement si aucune 100% fiable (D38) — sinon pas d’option faible
```

---

## E5 — Détail avant départ

```
┌─────────────────────────┐
│ ← Plus simple           │
├─────────────────────────┤
│ 1. Marche → arrêt X     │
│ 2. Monter wôrô « … »    │
│    Indices : …          │
│ 3. Descendre à Y        │
│ 4. Marche → destination │
│                         │
│ Fiabilité : bonne       │
│                         │
│ [ C’est parti ]         │
└─────────────────────────┘
```

---

## E6 — Guidage actif (cœur produit)

```
┌─────────────────────────┐
│ Étape 2/4          [×]  │
│ ████████░░░░  trajet    │
├─────────────────────────┤
│                         │
│      [  CARTE  ]        │
│      position + étape   │
│                         │
├─────────────────────────┤
│ MAINTENANT              │
│ Monte le wôrô           │
│ direction « Adjamé »    │
│                         │
│ Indices                 │
│ · panneau / cri / …     │
│                         │
│ Prochaine : descendre Y │
└─────────────────────────┘
```

**Overlays alertes :**
- Niveau 1 : bandeau orange « Approche — prépare-toi »
- Niveau 2 : plein / fort « C’est maintenant — descends »

---

## E8 — Arrivée

```
┌─────────────────────────┐
│                         │
│  Tu es arrivé.          │
│                         │
│  [ Nouveau trajet ]     │
│                         │
└─────────────────────────┘
```

Court. Vert pour l’état OK. Pas de gamification.
