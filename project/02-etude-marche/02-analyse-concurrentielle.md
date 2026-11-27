# Analyse concurrentielle

**Statut :** Brouillon — à valider par Dev  
**Date :** 2026-11-23  
**Règle :** Distinguer **annoncé** / **vérifié store ou source primaire** / **non vérifié**.  
Ne pas inventer de faiblesses. Le fondateur n'a pas encore testé les apps les plus proches.

Légende vérification :
- **A** = annoncé (site, fiche store, LinkedIn)
- **V** = vérifié via source store / site officiel / presse crédible sur le statut
- **NV** = non vérifié dans cette passe (expérience réelle in-app, volume users, qualité trajets)

---

## 1. Cartographie

| Acteur | Catégorie | Proximité au concept |
|---|---|---|
| AYOCA | Data + app voyageur + B2B | **Très élevée** |
| SANOUKA | App voyageur multimodal | **Très élevée** |
| Traaf | App + infra données / opérateurs-autorité | **Élevée** |
| Haikkat | App trajets TC Abidjan | **Élevée (maturité incertaine)** |
| SOTRA Mobile | App opérateur SOTRA | Moyenne (périmètre SOTRA) |
| Google Maps | Navigation générale | Faible sur informel |
| Yango | VTC / super-app | Faible (job différent) |
| Uber | VTC | **Retiré CI (sept. 2025)** |
| Heetch | VTC | **Arrêt annoncé (juin 2026)** |

---

## 2. Fiches concurrentes

### 2.1 AYOCA

| Critère | Contenu | Statut |
|---|---|---|
| Produit | Infrastructure données mobilité + AYOCA Mobility (voyageurs) + Transit (opérateurs) + Field (agents) + Analytics | A/V site |
| Fonctionnalités voyageur annoncées | Itinéraires multimodaux porte-à-porte ; SOTRA, gbaka, wôrô-wôrô, lagunaire, marche ; tarifs ; cartes ; offline | A |
| Données annoncées | 600+ lignes Abidjan ; 6 500+ arrêts validés ; GTFS ; scoring qualité | A |
| Cible | Voyageurs, compagnies, villes | A |
| Modèle | Data / B2B opérateurs + services voyageurs (détail pricing NV) | A |
| Niveau | Entreprise structurée, stack multi-produits, politique confidentialité à jour (juil. 2026) mentionnant Mobility | V site |
| Dispo store | Présence Play Store de « AYOCA Mobility » **non confirmée** dans cette recherche | NV |
| Avantages | Ambition data complète ; collecte terrain rémunérée ; B2B ; standard GTFS | A |
| Limites observables | Expérience réelle guidage live NV ; disponibilité grand public store à confirmer ; positionnement plus « infra » que pure consumer brand | Partiel |
| Partenariat possible | Réutiliser / license données GTFS plutôt que tout re-cartographier | Hypothèse |

**Source :** [ayoca.africa](https://www.ayoca.africa/), page confidentialité AYOCA.

---

### 2.2 SANOUKA

| Critère | Contenu | Statut |
|---|---|---|
| Produit | Assistant mobilité urbaine Abidjan | A/V |
| Fonctionnalités | Itinéraires SOTRA + gbaka + wôrô-wôrô + marche ; OSM ; offline SOTRA ; recherche lieux ; suivi parcours (annoncé LinkedIn) | A |
| Marché | Voyageurs Abidjan | A |
| Modèle | App gratuite, sans pubs / IAP signalés sur miroir store | V (miroir fiche) |
| Niveau | Bêta / v1 récente (stores ~janv.–mars 2026) ; ~79 installs cités sur miroir (ordre de grandeur **faible**, à re-vérifier Play Store) | V partiel |
| Positionnement | Décoder la mobilité locale ; transparence sur données imparfaites | A |
| Avantages | Message très proche du projet ; honesty beta ; indépendant | A |
| Limites | Early stage ; données approximatives assumées ; traction encore faible si chiffre installs correct | A/V partiel |
| Intégration | Concurrent direct consumer ; partenariat peu probable court terme | — |

**Sources :** fiche MWM / apppage `com.sanouka.app` ; post LinkedIn fondateur (mars 2026).

---

### 2.3 Traaf (Kaanari)

| Critère | Contenu | Statut |
|---|---|---|
| Produit | Compagnon trajet Grand Abidjan + plateforme données (GTFS / GTFS-RT / SIRI) | A/V |
| Fonctionnalités app (App Store) | Question écrite/voix ; itinéraires bus/gbaka/woro-woro ; lignes, arrêts, horaires ; favoris ; historique ; carte abonnement | A |
| Site | Infra temps réel pour citoyens / opérateurs / autorité ; recherche pilote corridor (ex. Yopougon–Plateau) | A/V |
| Cible | Usagers + écosystème data | A |
| Modèle | B2B/data + app (pricing NV) | A |
| Niveau | App iPhone listée ; Android NV ici ; ambition institutionnelle | Partiel |
| Avantages | Angle conversationnel ; standards transit ; vision ville | A |
| Limites | iPhone-only sur fiche App Store consultée (mass market CI = surtout Android) — **à confirmer** s'il existe une version Android | V fiche iOS |
| Partenariat | Possible côté données / corridor si ouverture | Hypothèse |

**Sources :** [traaf.app](https://traaf.app/), App Store « Traaf App ».

---

### 2.4 Haikkat

| Critère | Contenu | Statut |
|---|---|---|
| Produit | Indications trajets TC Abidjan (gbaka, wôrô-wôrô, bus) | A |
| Site | Liste d'attente / avant-première ; promesse temps réel | A |
| Pitch externe | Navigation + ambition e-ticket / fee par trajet | A (EU-Africa Business Forum) |
| Niveau | Early venture ; maturité store et usage réel **non confirmés** ici | NV |
| Avantages | Positionnement historique « première app indications TC » (claim) | A |
| Limites | Site orienté waitlist ; écart possible annonce vs produit live | Observé |

**Sources :** [haikkat.com](https://www.haikkat.com/), LinkedIn company, fiche exhibitor.

---

### 2.5 SOTRA Mobile

| Critère | Contenu | Statut |
|---|---|---|
| Produit | App officielle SOTRA | V |
| Fonctions | Infos lignes, temps réel passages (annoncé), carte virtuelle, rechargement, paiement QR/NFC | A/V presse |
| Périmètre | SOTRA uniquement | V |
| Limites | Pas le réseau informel multimodal | Structurel |
| Partenariat | Deep link / complément possible plus tard | Hypothèse |

---

### 2.6 Google Maps

| Critère | Contenu | Statut |
|---|---|---|
| Forces | GPS, marche, carte, trafic, adoption massive | V usage général |
| Limites sur job-to-be-done | Pas conçu comme guide wôrô-wôrô/gbaka local (destinations affichées, gares informelles) | Structurel |
| Rôle | Couche carto / concurrent partiel marche-route | — |

---

### 2.7 Yango

| Critère | Contenu | Statut |
|---|---|---|
| Produit | VTC (+ food, delivery, Pay) | V |
| Job | Course porte-à-porte payante | V |
| Statut CI | Acteur VTC majeur restant après sorties Uber/Heetch | V presse |
| Rapport au projet | Concurrent budget confort ; partenaire potentiel comparaison prix | — |

---

### 2.8 Uber

- **Statut :** retrait Côte d'Ivoire annoncé / effectif septembre 2025 (Agence Ecofin, The Africa Report, analyses 2026).
- **Implication :** plus un concurrent actif local ; leçons sur difficulté de rentabilité mobilité CI.

### 2.9 Heetch

- **Statut :** arrêt application CI annoncé pour le 27 juin 2026 (Afriveille / analyses marché).
- **Implication :** marché VTC se concentre ; hors scope cœur produit collectif.

---

## 3. Matrice comparative (cœur du job : « comment aller de A à B en TC local »)

| Critère | AYOCA | SANOUKA | Traaf | Haikkat | SOTRA Mobile | Maps | Yango |
|---|---|---|---|---|---|---|---|
| Gbaka / wôrô-wôrô | A oui | A oui | A oui | A oui | Non | Limité | Non |
| SOTRA | A oui | A oui | A oui | A oui | Oui | Variable | Non |
| Multimodal + marche | A oui | A oui | A oui | A partiel | Non | Marche oui | Non |
| Guidage live GPS trajet TC | NV | A partiel | NV | NV | NV | Navigation route | Course VTC |
| Offline | A oui | A (SOTRA) | NV | NV | NV | Partiel | Non cœur |
| Android mass market | NV | V | NV (iOS V) | NV | V | V | V |
| Maturité / traction | Infra + multi-produits | Early beta | Early + B2B data | Incertain | Opérateur | Géant | Fort VTC |

---

## 4. Synthèse concurrentielle (honnête)

1. **L'idée n'est pas unique.** AYOCA, SANOUKA, Traaf (et Haikkat en annonce) adressent déjà le trajet multimodal abidjanais incluant l'informel.
2. **Le marché consumer est fragmenté et encore early** sur plusieurs acteurs (bêta, waitlist, iOS-first, installs faibles signalées pour SANOUKA).
3. **AYOCA** semble le plus avancé côté **données et stack complète** (si les chiffres lignes/arrêts sont exacts — non audités ici).
4. **SANOUKA** est le jumeau le plus proche en **promesse consumer** et phase (early).
5. **Traaf** peut être dangereux si l'autorité / opérateurs s'y branchent (données officielles) ; angle conversationnel différenciant.
6. **Uber/Heetch** sortis : le segment VTC se durcit ; ça ne libère pas le créneau info TC informel.
7. Pour un fondateur solo low-budget, les options stratégiques réalistes sont :
   - **Différenciation expérience** (guidage pas-à-pas ultra clair B1, confiance scorée, pédagogie nouveaux) **si** les existants restent faibles en UX live ;
   - **Niche distribution** (Android low-end, offline agressif, communautés) ;
   - **Partenariat données** plutôt que re-cartographier tout ;
   - Ou **pivot** si tests montrent qu'AYOCA/SANOUKA/Traaf couvrent déjà 80 % du besoin.

**Action obligatoire avant positionnement figé :** tests fondateur des apps disponibles (D11).
