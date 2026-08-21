# Deen Companion 🌙

**Le compagnon numérique du musulman moderne**

> "Apprendre, pratiquer, progresser et se rapprocher d'Allah au quotidien."

## Structure du projet

```
lib/
├── main.dart                          # Point d'entrée
├── core/
│   ├── theme/
│   │   └── app_theme.dart            # Thème (couleurs, typographie)
│   ├── router/
│   │   └── app_router.dart           # Navigation (go_router)
│   ├── widgets/
│   │   └── main_scaffold.dart        # Bottom navigation
│   ├── constants/                    # Constantes globales
│   └── utils/                        # Utilitaires
├── data/
│   ├── datasources/                  # Sources de données (JSON, SQLite, API)
│   ├── models/                       # Modèles de données
│   └── repositories/                 # Implémentation des repositories
├── domain/
│   ├── entities/                     # Entités métier
│   └── usecases/                     # Cas d'usage
└── presentation/
    ├── screens/
    │   ├── home/                     # Écran d'accueil
    │   ├── quran/                    # Bibliothèque Coran
    │   ├── prayer/                   # Prières & Piliers
    │   ├── dhikr/                    # Dhikr, Salawat, Invocations
    │   └── profile/                  # Profil & Statistiques
    ├── widgets/                      # Widgets réutilisables
    └── providers/                    # Providers Riverpod
```

## Installation

### Prérequis
- Flutter SDK 3.19+
- Dart 3.0+
- Android Studio ou VS Code

### 1. Cloner et installer
```bash
flutter pub get
```

### 2. Polices arabes
Télécharge les polices et place-les dans `assets/fonts/` :
- [Amiri Regular & Bold](https://fonts.google.com/specimen/Amiri)
- [Scheherazade New](https://fonts.google.com/specimen/Scheherazade+New)

### 3. Données JSON
Crée les fichiers dans `assets/data/` :
- `quran_fr.json` - Versets du Coran avec traduction française
- `hadiths_nawawi.json` - Les 40 hadiths de An-Nawawi
- `salawat.json` - Collection de Salawat
- `duas.json` - Invocations quotidiennes

### 4. Lancer l'application
```bash
flutter run
```

## Packages principaux

| Package | Usage |
|---------|-------|
| `flutter_riverpod` | Gestion d'état |
| `go_router` | Navigation |
| `adhan` | Calcul des horaires de prière |
| `just_audio` | Lecture audio (récitations) |
| `sqflite` | Base de données locale |
| `flutter_local_notifications` | Rappels de prière |
| `geolocator` | Localisation pour les horaires |
| `google_fonts` | Typographie (Nunito Sans) |

## Fonctionnalités à développer

### Phase 1 (MVP) ✅
- [x] Architecture en couches (présentation/domaine/données)
- [x] Navigation 5 onglets
- [x] Thème islamique (couleurs, police arabe)
- [x] Écran d'accueil avec bannière de prière
- [x] Bibliothèque Coran (base)
- [x] Compteur de Dhikr avec haptique
- [x] Collection Salawat
- [x] Profil avec statistiques et badges

### Phase 2
- [ ] Calcul des horaires de prière réel (package `adhan`)
- [ ] Géolocalisation automatique
- [ ] Notifications locales pour les prières
- [ ] Chargement des données JSON (Coran, Hadiths)
- [ ] Lecteur audio (récitations)
- [ ] Calculateur de Zakat

### Phase 3
- [ ] Guide illustré Hajj & Omra
- [ ] Module Tassawouf & Spiritualité
- [ ] Système de défis avec badges
- [ ] Calendrier islamique interactif
- [ ] Assistant spirituel (IA)
- [ ] Mode hors ligne complet
- [ ] Synchronisation cloud

## Architecture Clean Architecture

```
UI (Screens/Widgets)
       ↓
Providers (Riverpod)
       ↓
Use Cases (Domain)
       ↓
Repositories (abstractions)
       ↓
Data Sources (JSON/SQLite/API)
```

## Contribution

Le projet suit les conventions Flutter standard :
- Nommage snake_case pour les fichiers
- CamelCase pour les classes
- Commentaires en français
