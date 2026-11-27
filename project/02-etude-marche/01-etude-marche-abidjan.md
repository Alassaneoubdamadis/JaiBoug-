# Étude de marché — Mobilité urbaine Abidjan (synthèse)

**Statut :** Brouillon — à valider par Dev  
**Date :** 2026-11-23  
**Périmètre :** Grand Abidjan / Côte d'Ivoire (focus usagers transport collectif)  
**Méthode :** Sources secondaires publiques (AMUGA, presse, sites officiels, fiches apps).  
**Limite :** Pas d'enquête terrain primaire dans ce document. Chiffres de parts modales souvent basés sur 2020 ; à retraiter avec prudence.

---

## 1. Taille et structure du besoin

Le Grand Abidjan repose massivement sur le **transport collectif artisanal / non conventionné** (gbaka, wôrô-wôrô) en complément ou substitution du réseau conventionné (SOTRA, bateaux-bus, taxis/VTC).

### Chiffres repères (sources secondaires)

| Indicateur | Ordre de grandeur | Source / note |
|---|---|---|
| Déplacements gbaka / jour ouvrable | ~3,24 millions | Chiffres AMUGA 2020 repris par presse 2026 (CINEWS, Ivoirematin) |
| Part gbaka dans mobilité totale Grand Abidjan | ~19 % | Idem (AMUGA 2020 via presse) |
| Part gbaka dans transport collectif / TC | ~42 % / ~45 % | Idem |
| Transport artisanal dans l'offre collective | ~80 % de l'offre | PMUA / projets connexes transports artisanaux |
| Ancienne déclaration (2020) | « 70–75 % des déplacements par gbaka » | APA / 225.ci — **à ne pas mélanger** avec les parts AMUGA plus fines ; signal de dominance seulement |

**Lecture :** le besoin de se déplacer via gbaka / wôrô-wôrô n'est pas marginal : c'est le **cœur du système**. Toute appli qui ignore l'informel ignore la majorité pratique des trajets collectifs.

AMUGA publie un tableau de parts modales 2020 (`amuga.ci/mobilite-en-chiffres/`) ; le détail chiffré complet n'a pas pu être extrait textuellement ici (image). À reconsulter pour citation précise ligne à ligne.

---

## 2. Habitudes de déplacement (synthèse qualitative)

D'après documentation institutionnelle (AMUGA, PMUA) et descriptions locales :

- Trajets souvent **multi-segments** (marche → wôrô-wôrô → gbaka → marche).
- Information voyageur **orale / locale** (couleurs de wôrô-wôrô par commune, destinations criées, gares informelles).
- Paiement encore largement **cash** sur l'artisanal ; digitalisation plus avancée côté SOTRA (SOTRA Mobile, mobile money).
- Qualité de service artisanal : flexible mais **peu prévisible** (fréquences, confort, sécurité variables) — PMUA le documente comme limite structurelle.
- Projets structurants à venir (BRT, métro) : pression de modernisation / régulation sur les gbakas (annonces DGTTC 2026).

---

## 3. Problèmes voyageurs (liés au projet)

Problèmes **plausibles et documentés comme structurels** (pas inventés pour le projet) :

1. **Information fragmentée** : savoir quel véhicule prendre, où monter, quelle destination afficher / crier.
2. **Correspondances peu lisibles** pour non-initiés.
3. **Incertitude temps / tarif** sur l'artisanal.
4. **Barrière d'entrée** pour nouveaux arrivants / étudiants / visiteurs.
5. Écart entre digitalisation (paiement SOTRA) et besoin d'**information multimodale** (signal presse sur SOTRA Mobile, début 2026).

Ce que le projet vise en priorité : (1), (2), (4) via guidage.

---

## 4. Besoins transporteurs / entreprises (aperçu)

Non validés par entretien primaire ici. Signaux secondaires :

- Opérateurs artisanaux : atomisation, outils faibles, suivi flotte limité (PMUA).
- Digitalisation opérateurs : billetterie, flotte, analytics — marché que **AYOCA Transit** et **Traaf** (côté données/autorité) adressent déjà en annonce.
- Villes / AMUGA : besoin de données pour planification (historique plateforme info 2022 ; chantiers cartographie gbaka 2026).

**Implication année 1 (décision D07) :** ne pas construire B2B maintenant ; surveiller ces acteurs comme futurs partenaires ou concurrents B2B.

---

## 5. Opportunités commerciales (hypothèses, non garanties)

| Opportunité | Attractivité | Maturité marché | Commentaire |
|---|---|---|---|
| App voyageur gratuite (info + guidage) | Forte utilité potentielle | **Concurrentielle** | Plusieurs apps annoncent déjà ce job |
| Pub locale / partenariats | Possible à volumétrie | Faible preuves locales | Nécessite audience réelle |
| Premium voyageur | Incertain | Faible | Pouvoir d'achat mass market limité |
| B2B flotte / API | Potentiel moyen-long terme | Acteurs déjà positionnés | Reporter (D07) |
| Commission VTC | Faible fit v1 | Yango dominant post-Uber/Heetch | Partenariat deep-link plus réaliste que concurrence |

---

## 6. Données ouvertes existantes (actif stratégique)

- **OpenStreetMap / Jungle Bus / AFD / OSM-CI** : campagnes 2019–2021, lignes SOTRA + gbaka + wôrô-wôrô, exports GTFS (Digital Transport for Africa / GitLab Abidjan).
- Limite : données **peuvent être datées** ; le réseau informel évolue.
- Aligné avec la méthode fondateur (D04) : repartir d'OSM/GTFS + requalifier.

---

## 7. Lecture marché pour le projet

- Le **besoin usager** est réel et massif.
- Le marché digital « info + itinéraire multimodal Abidjan » n'est **pas vide**.
- La compétition se joue sur : **qualité des données**, **expérience de guidage réelle**, **fiabilité**, **distribution Android**, **confiance**.
- Avec solo + budget serré, l'opportunité n'est viable que si on trouve un **angle net** face à AYOCA / SANOUKA / Traaf — ou un partenariat données — plutôt qu'un clone.

Voir `02-analyse-concurrentielle.md`.
