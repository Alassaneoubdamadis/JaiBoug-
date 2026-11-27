# DECISIONS

Journal des décisions validées. Ne pas modifier une décision sans informer Dev.

## 2026-11-23 — Découverte entrepreneuriale (validée)

| ID | Décision |
|---|---|
| D01 | Problème prioritaire : usagers Abidjan qui ne connaissent pas wôrô-wôrô/gbaka (perte de temps / se perdre) + nouveaux/étudiants/occasionnels qui n'osent pas le transport informel. |
| D02 | Même produit pour les deux publics ; différenciation surtout via onboarding / ton. |
| D03 | Ambition géographique v1 : tout Abidjan, avec niveaux de confiance + marquage « à confirmer ». |
| D04 | Méthode données : OSM/GTFS + sources web ; score de confiance ; vérification terrain solo progressive. |
| D05 | Modes v1 : wôrô-wôrô + gbaka + marche + SOTRA. VTC/taxi compteur plus tard. |
| D06 | Lancement public B1 : itinéraire avant départ + GPS + instructions texte + alertes d'approche. Voix + « je suis perdu » ensuite. |
| D07 | Année 1 : B2C uniquement. B2B plus tard si traction. |
| D08 | Succès 12 mois : ~1 000 utilisateurs actifs / mois, sans exiger un fort revenu. |
| D09 | Contraintes : solo ; quasi plein temps ; revenu à côté 100–150 k FCFA/mois ; budget tech minimal. |
| D10 | Acquisition initiale : bouche-à-oreille proches → invitations ; 5–10 testeurs réalistes mois 1. |
| D11 | Angle mort assumé temporairement : AYOCA, SANOUKA, Traaf, Haikkat non testés par le fondateur (à corriger avant positionnement figé). |
| D12 | Verdict opportunité validé : pertinent à explorer en lean ; pas encore prouvé comme business différenciant ; pas de gros investissement tech avant validation terrain + tests concurrents. |
| D13 | Nom provisoire : **JaiBougé** (technique `jaibouge`). Personnalité : clair, local, fiable. Domaine/handles à réserver par Dev (prio : 1 domaine + IG/TikTok/FB/WhatsApp). |
| D14 | « Bouge » seul écarté comme nom exact (encombrement domaine/stores/marque). |
| D15 | Positionnement provisoire : « JaiBougé t’accompagne pendant ton trajet à Abidjan : indications claires à chaque étape, pour avancer sans te perdre. » (B1 = GPS+texte+alertes ; voix/aide perdu plus tard). |
| D16 | Mission : « Aider chacun à se déplacer à Abidjan sans stress, même sans connaître les lignes. » |
| D17 | Vision : « Faire de JaiBougé le compagnon de trajet le plus fiable du transport local à Abidjan, puis en Côte d’Ivoire. » |
| D18 | Valeurs : Fiabilité · Simplicité · Ancrage local. |
| D19 | Promesse commerciale : « JaiBougé m’accompagne jusqu’à destination, simplement. » |
| D20 | Slogan : « Bouge sans te perdre. » |
| D21 | Ton de voix : T1 en trajet (direct, calme) · T2 en marketing (chaleureux, local dosé). Tutoiement partout. |
| D22 | Direction visuelle : V1 Urbain net — contrastes francs, carte lisible, peu d’ornement. Logo/maquettes plus tard. |
| D23 | Couleurs : bleu profond = marque/UI principale · vert = états positifs seulement · orange = alertes secondaires. |
| D24 | Charte de marque validée (étape 4) — base provisoire ; logo/maquettes après Phase 1. |
| D25 | Phase 1 validée globalement. Phase 2 ouverte (personas, parcours, MVP, enquêtes, CDC). |
| D26 | Personas MVP : les deux segments en parallèle dès mois 1 (nouveaux/étudiants/occasionnels + habitants qui se perdent encore). |
| D27 | Motifs trajet testeurs : mix à peu près égal (travail/stage · école/fac · ponctuels). |
| D28 | Frein principal : ne pas savoir quelle ligne / quel véhicule prendre. |
| D29 | Contournement actuel dominant : demander aux gens (A) + appeler un proche / WhatsApp (B). |
| D30 | Contrainte mobile : data souvent limitée/coupures (A) + très variable selon la personne (C). Hypothèse produit : utilité offline légère à tester. |
| D31 | Âge testeurs réalistes : mix large (pas une seule tranche). |
| D32 | Personas nommées : Ophélie (nouvelle/occasionnelle) · Habib (habitant hors zone connue). |
| D33 | Personas validées (Ophélie + Habib). |
| D34 | Parcours critique : détailler d’abord A (avant départ → arrivée), puis B (GPS + alertes en trajet). |
| D35 | Parcours MVP : plusieurs correspondances dès le jour 1 (pas limité à direct / 1 change). |
| D36 | Entrée trajet : position GPS actuelle + destination en texte. |
| D37 | Choix itinéraire : 2–3 options courtes (ex. plus simple / moins de changes / plus rapide estimé). |
| D38 | Données peu fiables : proposer « à confirmer » seulement s’il n’existe aucune option fiable ; toujours marquer clairement. |
| D39 | Monter dans le bon véhicule : aide par texte clair (ligne / destination / indices) — pas de photo obligatoire au MVP. |
| D40 | Alerte descente : deux niveaux — approche + « c’est maintenant ». |
| D41 | Parcours usager validé (A bout en bout + B en trajet) — voir `02-parcours-draft.md`. |
| D42 | Premier livrable testable : vraie application mobile (pas proto-only / WhatsApp / PWA seule). |
| D43 | *(Délégation Dev)* Géo MVP : tout Abidjan + confiance graduée (fidèle D03), pas un seul corridor exclusif. |
| D44 | *(Délégation)* MVP in/out + succès mois 1–3 figés dans `03-mvp.md`. |
| D45 | *(Délégation)* Enquêtes : 8–12 entretiens flash + tests concurrents fondateur + invitations testeurs (`04-enquetes-low-cost.md`). |
| D46 | *(Délégation)* CDC MVP F01–F14 / NF01–NF05 (`05-cahier-des-charges.md`). |
| D47 | *(Délégation)* Offline léger = P1 ; voix / « perdu » = P2 ; Android milieu de gamme prioritaire. |
| D48 | Phase 2 clôturée par délégation. Main rendue à Dev pour Phase 3 (UX/UI). |
| D49 | Phase 3 démarrée (go Dev). Wireframes avant maquettes ; pas de code écrans définitifs avant validation maquettes. |
| D50 | Carte écrans MVP validée : cœur E2→E8 ; secondaires E9–E11 (offline, compte, confiance). |
| D51 | Onboarding E1 : 2–3 écrans courts (promesse · comment ça marche · permission GPS). |
| D52 | Wireframes E1–E8 figés — passage aux maquettes. |
| D53 | Direction visuelle maquettes validée : bleu `#0B3D91` · vert OK · orange alertes · DM Sans · `project/05-ux/maquettes/`. |
| D54 | Phase 3 validée (wireframes + maquettes + proto HTML v0). Phase 4 ouverte. |
| D55 | Stack mobile : Flutter (Android d’abord). |
| D56 | Backend : Fastify + Postgres (choix B confirmé ; Nest écarté). |
| D57 | Cartes : MapLibre (Flutter). |
| D58 | Données géo : Postgres + PostGIS (MVP). OTP plus tard si besoin. |
| D59 | DB : **Neon** (Postgres + PostGIS). API / Flutter en local au démarrage ; API cloud plus tard pour testeurs distants. |
| D60 | Stack figée : Flutter · Fastify · Neon (PostGIS) · MapLibre · API locale d’abord. |
| D61 | Modules MVP validés M0–M7 (ordre `02-modules-mvp.md`). |
| D62 | M0 OK : Neon connecté · `/health` `db.connected: true` · PostGIS à confirmer via SQL. |
| D63 | M1 OK : schéma `stops` / `lines` / `line_stops` / `route_segments` appliqué sur Neon. |
| D64 | M2 OK : `POST /routes` renvoie des options (seed démo). |
| D65 | M4–M5 livrés : E5 détail + CTA · E6 guidage MapLibre · alertes approche/maintenant · E8 arrivée. |
