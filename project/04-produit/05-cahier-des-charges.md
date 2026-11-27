# Cahier des charges — JaiBougé MVP

**Date :** 2026-11-23  
**Statut :** CDC Phase 2 (base pour Phase 3 UX puis Phase 4 tech)  
**Marque :** JaiBougé · Slogan : Bouge sans te perdre.

---

## 1. Contexte

App mobile B2C Abidjan qui accompagne les trajets en transport local (informel + SOTRA + marche), du choix de ligne jusqu’à la destination, sans surpromesse.

## 2. Utilisateurs

| Persona | Besoin clé |
|---|---|
| Ophélie | Savoir quoi monter avant / à l’arrêt, sans l’air perdue |
| Habib | Sortir de ses lignes habituelles sans appeler un proche |

## 3. Exigences fonctionnelles (MVP)

| ID | Exigence | Priorité |
|---|---|---|
| F01 | Saisie trajet : GPS position + destination texte | P0 |
| F02 | Calcul / affichage de 2–3 itinéraires (simple / moins de changes / plus rapide estimé) | P0 |
| F03 | Modes : wôrô-wôrô, gbaka, marche, SOTRA | P0 |
| F04 | Plusieurs correspondances sur un même trajet | P0 |
| F05 | Guidage étape par étape (texte) + carte | P0 |
| F06 | Aide montée : texte ligne / destination / indices | P0 |
| F07 | Alertes descente : approche + « c’est maintenant » | P0 |
| F08 | Score de confiance + libellé « à confirmer » (règle D38) | P0 |
| F09 | Couverture ambition Abidjan ; qualité variable affichée | P0 |
| F10 | Consultation étapes si data coupe (offline léger) | P1 |
| F11 | Onboarding différencié Ophélie (plus guidé) | P1 |
| F12 | Compte léger / accès testeurs | P1 |
| F13 | Voix | P2 (plus tard) |
| F14 | « Je suis perdu » | P2 (plus tard) |

## 4. Exigences non fonctionnelles

| ID | Exigence |
|---|---|
| NF01 | Solo-maintenable ; budget tech minimal |
| NF02 | UI urbaine nette ; bleu profond ; vert = OK ; orange = alerte secondaire |
| NF03 | Ton trajet : direct, calme, tutoiement |
| NF04 | Pas de surpromesse : ne jamais afficher comme certain une donnée faible |
| NF05 | Perf acceptable sur Android milieu de gamme (priorité marché CI) |

## 5. Données

- Sources : OSM / GTFS / web + vérif terrain progressive (D04)  
- Chaque segment : score de confiance  
- Règle affichage public : seuil à fixer (encore ouvert) — en attendant : D38

## 6. Hors CDC MVP

Monétisation complexe, B2B, photos véhicules obligatoires, VTC, admin back-office lourd.

## 7. Critères d’acceptance (résumé)

Un testeur peut : entrer une destination → choisir une option → suivre les étapes → recevoir 2 alertes de descente → arriver, sur un trajet multimodal Abidjan, sans appeler un tiers.

## 8. Suite

Phase 3 : wireframes → maquettes → prototype alignés sur ce CDC.  
Phase 4 : architecture & stack (à challenger).
