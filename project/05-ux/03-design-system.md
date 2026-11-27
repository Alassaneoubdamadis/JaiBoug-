# Design system — JaiBougé (maquettes)

**Date :** 2026-11-23  
**Statut :** validé — 2026-11-23 (D53)  
**Direction :** urbain net (D22) · fiabilité / simplicité / ancrage local

---

## Principes UI

1. Une action principale par écran.  
2. Texte d’étape lisible sans zoomer (guidage > déco).  
3. Carte = fond utile, pas poster.  
4. Jamais faire passer une donnée faible pour certaine.  
5. Pas de cards décoratives : blocs seulement s’ils aident le choix (liste trajets).

## Couleurs

| Token | Rôle | Hex proposé |
|---|---|---|
| `--blue-900` | Marque / header / CTA principal | `#0B3D91` |
| `--blue-700` | Liens / focus | `#1A56C4` |
| `--ink` | Texte principal | `#0F172A` |
| `--muted` | Secondaire | `#64748B` |
| `--surface` | Fond app | `#F7F9FC` |
| `--card` | Surface liste | `#FFFFFF` |
| `--line` | Séparateurs | `#E2E8F0` |
| `--green-600` | États OK / arrivé | `#15803D` |
| `--orange-500` | Alertes secondaires / approche | `#F59E0B` |
| `--orange-700` | Alerte « maintenant » | `#C2410C` |
| `--warn-bg` | Fond « à confirmer » | `#FFFBEB` |

## Typo (proposition)

| Rôle | Police | Fallback |
|---|---|---|
| UI / corps | **DM Sans** | system-ui |
| Chiffres étapes / focus | **DM Sans** SemiBold | system-ui |

Évité volontairement : Inter / Roboto comme identité ; pas de serif display dans l’app trajet.

## Rayons & espace

- Radius boutons / champs : `10px` (pas pill)  
- Padding écran : `16–20px`  
- CTA bas d’écran : hauteur min `48px`

## Composants clés

- **CTA primaire** : fond bleu-900, texte blanc  
- **Carte trajet** : bordure line, tap → détail  
- **Badge fiable** : texte muted ou petit check  
- **Badge à confirmer** : fond warn-bg + texte orange-700  
- **Bandeau approche** : orange-500  
- **Plein « maintenant »** : orange-700 dominant, texte blanc  

## Motion (2–3 intentions)

1. Transition douce étape → étape (150–200 ms).  
2. Alerte approche : slide-down bandeau.  
3. Alerte maintenant : pulse court une fois (pas boucle agressive).
