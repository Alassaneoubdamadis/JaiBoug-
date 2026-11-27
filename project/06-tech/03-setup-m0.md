# M0 — Setup monorepo + Neon

**Statut :** quasi clos (D62) — M1 ouvert  
**Date :** 2026-11-23

## Fait

- [x] `.gitignore`, `.env.example`, `README.md`
- [x] `apps/api` Fastify + `/health` + client `pg`
- [x] Placeholder `apps/mobile`
- [x] Projet Neon créé par Dev · `DATABASE_URL` déplacée dans `.env` (pas dans `.env.example`)
- [x] Script SQL PostGIS : `apps/api/sql/001_postgis.sql`

## À faire maintenant (terminal local — le shell Cursor casse sur l’apostrophe du chemin)

1. Neon SQL Editor → coller / exécuter `001_postgis.sql`.
2. Dans un terminal hors Cursor (ou chemin entre guillemets) :
   ```bat
   cd /d "C:\Users\djama\Documents\t'as bougé\apps\api"
   npm install
   npm run dev
   ```
3. Ouvrir `http://localhost:3000/health` → `db.connected: true`.
4. **Sécurité :** le mot de passe a un moment été dans `.env.example` — **rotate** le role password Neon si le fichier a pu être partagé / commit.
5. Flutter : `flutter create` dans `apps/mobile` quand prêt.

## Note MCP Neon

Le compte MCP listé ne voit pas encore ce projet (autre org / compte). Connexion app via `.env` OK.
