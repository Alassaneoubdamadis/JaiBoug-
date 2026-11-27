# JaiBougé — Flutter (M3)

Onboarding E1 · Home E2 · Liste trajets E4 (API M2).

## Lancer (Windows)

**Important :** ne pas lancer Flutter depuis `Documents\t'as bougé` (apostrophe → `aapt` fail).

Copie de travail ASCII (réelle) :

```bat
cd /d C:\dev\jaibouge\apps\mobile
flutter run
```

API :

```bat
cd /d C:\dev\jaibouge\apps\api
npm install
npm run dev
```

Idéal : ouvrir le dossier `C:\dev\jaibouge` dans Cursor.

## API URL

- Émulateur Android (défaut) : `http://10.0.2.2:3000`
- Téléphone réel : IP de ton PC, ex.
```bat
flutter run --dart-define=API_BASE_URL=http://192.168.x.x:3000
```

## Test seed

Destination : `Plateau` (près de Yopougon dans le seed).
