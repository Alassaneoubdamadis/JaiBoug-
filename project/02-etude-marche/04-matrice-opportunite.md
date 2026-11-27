# Matrice d'opportunité + avis de pertinence

**Statut :** Remis à Dev — en attente validation  
**Date :** 2026-11-23  
**Base :** Découverte validée + étude marché / concurrence (brouillons validés)

Échelle utilisée (sauf précision) : **1 = faible** → **5 = fort**  
Les scores sont des **jugements argumentés**, pas des mesures terrain.

---

## 1. Matrice des problèmes / opportunités

### P1 — Ne pas savoir quel véhicule prendre / où monter / où descendre (informel + SOTRA)

| Critère | Évaluation |
|---|---|
| **Problème** | Information trajet fragmentée sur wôrô-wôrô, gbaka, correspondances, SOTRA |
| **Population** | Usagers Abidjan (locaux peu experts sur certains axes + nouveaux / étudiants / occasionnels) — population large |
| **Fréquence** | Élevée pour nouveaux / trajets inhabituels ; plus faible pour habitués de leur ligne quotidienne |
| **Solutions existantes** | AYOCA, SANOUKA, Traaf, Haikkat (annonces), oralité locale, Maps (partiel), SOTRA Mobile (SOTRA seul) |
| **Limites observées** | Apps early / maturité inégale ; fondateur n'a pas testé les plus proches ; données informelles difficiles à maintenir ; adoption encore peu visible pour certains |
| **Opportunité commerciale** | **3/5** — utilité forte, monétisation B2C difficile à court terme (gratuit attendu) |
| **Difficulté technique** | **4/5** — moteur multimodal + données vivantes + guidage GPS fiable |
| **Coût de validation** | **2/5** — faible si tests apps concurrentes + 5–10 proches sur trajets réels (sans gros serveur) |

### P2 — Peur / non-usage du transport informel (nouveaux, étudiants, occasionnels)

| Critère | Évaluation |
|---|---|
| **Problème** | Barrière de confiance et de lisibilité |
| **Population** | Sous-segment plus petit que P1, mais à forte intensité de douleur |
| **Fréquence** | À chaque nouveau trajet / arrivée en ville |
| **Solutions existantes** | Mêmes apps + VTC (Yango) comme échappatoire payante |
| **Limites observées** | VTC coûteux ; apps info existent mais expérience « rassurante pas à pas » à vérifier |
| **Opportunité commerciale** | **3/5** — bon angle d'acquisition / messaging ; revenue direct limité |
| **Difficulté technique** | **3/5** si on reste sur onboarding + B1 ; **5/5** si voix + assistance humaine |
| **Coût de validation** | **2/5** — entretiens / tests avec étudiants & nouveaux |

### P3 — Accompagnement live complet (voix, alertes, aide si perdu)

| Critère | Évaluation |
|---|---|
| **Problème** | Se perdre en cours de trajet, rater l'arrêt |
| **Population** | Sous-ensemble de P1/P2 |
| **Fréquence** | Moyenne (surtout trajets non habituels) |
| **Solutions existantes** | Navigation Maps (route/marche) ; apps TC locales (niveau live NV) ; rien d'équivalent VTC sur TC informel clairement dominant |
| **Limites observées** | GPS urbain imparfait ; alertes d'arrêt complexes ; support « perdu » coûteux |
| **Opportunité commerciale** | **3/5** — différenciateur possible **si** concurrents restent faibles sur le live |
| **Difficulté technique** | **5/5** pour pack complet ; **3–4/5** pour B1 (GPS + texte + alertes) |
| **Coût de validation** | **2–3/5** — prototype guidage sur 1–2 axes avant ville entière |

### P4 — B2B flotte / lignes / API / stats (année 1)

| Critère | Évaluation |
|---|---|
| **Problème** | Outils faibles côté opérateurs / institutions |
| **Population** | Transporteurs, coopératives, institutions |
| **Fréquence** | Quotidienne côté ops |
| **Solutions existantes** | AYOCA Transit/Field/Analytics, Traaf (data), SOTRA côté bus, chantiers État |
| **Limites observées** | Cycle de vente long ; acteurs déjà positionnés |
| **Opportunité commerciale** | **2/5 pour toi en année 1** (potentiel plus tard **3–4/5**) |
| **Difficulté technique** | **4/5** |
| **Coût de validation** | **4/5** — il faut crédibilité + temps commercial |

**Décision déjà prise (D07) :** P4 hors scope année 1 — cohérent avec cette matrice.

---

## 2. Synthèse scores (focus année 1)

| Problème | Opportunité | Difficulté | Coût validation | Priorité recommandée |
|---|---|---|---|---|
| P1 Info trajet A→B | 3 | 4 | 2 | **Oui — cœur** |
| P2 Confiance nouveaux | 3 | 3 | 2 | **Oui — angle messaging** |
| P3 Live complet | 3 | 5 → 3–4 en B1 | 2–3 | **B1 seulement au lancement** |
| P4 B2B | 2 (an 1) | 4 | 4 | **Non — plus tard** |

---

## 3. Conditions de viabilité (non négociables)

Pour que le projet vaille la peine **malgré** la concurrence :

1. **Tests concurrents** : constater un écart réel (UX guidage, Android, offline, clarté « monte/descends », fiabilité) — sinon stop ou partenariat.
2. **Données** : ne pas promettre « tout Abidjan parfait » ; scorings + « à confirmer » (déjà décidé).
3. **Scope** : tenir B1 + 4 modes ; ne pas dériver vers voix/support/B2B trop tôt.
4. **Validation cheap** : 5–10 proches + trajets réels **avant** architecture lourde.
5. **Différenciation écrite** : une phrase que AYOCA/SANOUKA/Traaf ne peuvent pas copier en 1 mois (souvent : exécution + niche d'usage, pas feature liste).

---

## 4. Avis honnête de pertinence commerciale

### Ce qui est solide
- Le problème usager est **réel**, fréquent, ancré dans la structure modale d'Abidjan.
- Le périmètre B1 + modes choisis + B2C an 1 est **plus raisonnable** que la vision initiale « tout + B2B + voix ».
- Le coût de **première validation** est bas : tu peux apprendre sans brûler ton revenu.

### Ce qui est fragile
- Le marché digital n'est **pas vide** : AYOCA / SANOUKA / Traaf sont des menaces directes.
- Monétisation B2C année 1 : **faible** (aligné avec ton objectif 1 000 MAU sans fort revenu, mais ce n'est pas encore une entreprise rentable).
- Solo + toute la ville + 4 modes + guidage live : **charge élevée** ; le risque n°1 est la qualité des données et l'acquisition au-delà de 5–10 proches.
- Sans angle clair après tests apps, tu risques un **clone tardif et sous-capitalisé**.

### Verdict

| Question | Réponse |
|---|---|
| Y a-t-il un problème utile à résoudre ? | **Oui** |
| Y a-t-il une opportunité « océan bleu » ? | **Non** |
| Le projet mérite-t-il d'être exploré (Phase 1–2) ? | **Oui, sous conditions** |
| Mérite-t-il aujourd'hui un gros investissement tech ? | **Non** — validation terrain + tests concurrents d'abord |
| Probabilité de business viable en 12 mois (revenus) | **Faible à moyenne basse** |
| Probabilité d'apprendre / atteindre ~1 000 MAU si exécution disciplinée | **Moyenne** — dépend différenciation + données + 2ᵉ canal d'acquisition |

**En une phrase :**  
projet **pertinent à explorer et prototyper lean**, **pas encore prouvé comme entreprise différenciante** ; la suite ne se justifie que si les tests d'AYOCA/SANOUKA/Traaf révèlent un trou d'expérience exploitable, ou une voie de partenariat données.

---

## 5. Recommandation d'équipe pour la suite immédiate

1. Valider cette matrice.  
2. Avant de figer la marque (étape 4), **tester au moins 2 apps** (SANOUKA + AYOCA ou Traaf).  
3. Ensuite seulement : positionnement + nom.
