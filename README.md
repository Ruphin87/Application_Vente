# 🌿 Produit App — Application Agricole Madagascar

Application mobile Flutter complète pour connecter les producteurs agricoles et acheteurs à Madagascar.

---

## 📱 Écrans développés

| Écran | Fichier | Description |
|-------|---------|-------------|
| Splash Screen | `splash_screen.dart` | Écran d'accueil animé |
| Connexion | `login_screen.dart` | Login téléphone/mot de passe + Google/Facebook |
| Accueil | `home_screen.dart` | Feed produits, catégories, alerte prix |
| Créer annonce | `create_announcement_screen.dart` | Formulaire de publication produit |
| Market Pulse | `market_pulse_screen.dart` | Prix marché, graphiques, carte distribution |
| Détail produit | `product_detail_screen.dart` | Fiche produit complète avec commande |
| Profil vendeur | `profile_screen.dart` | Profil avec stats de vente et produits |
| Messagerie | `chat_screen.dart` | Liste conversations + chat en temps réel |

---

## 🚀 Installation

### Prérequis
- Flutter SDK ≥ 3.0.0 ([installer Flutter](https://docs.flutter.dev/get-started/install))
- Dart SDK ≥ 3.0.0
- Android Studio ou VS Code avec extension Flutter
- Un émulateur Android/iOS ou un appareil physique

### Étapes

```bash
# 1. Cloner / extraire le projet
cd produit_app

# 2. Installer les dépendances
flutter pub get

# 3. Lancer l'application
flutter run

# Pour un build APK Android
flutter build apk --release

# Pour un build iOS (macOS requis)
flutter build ios --release
```

---

## 📦 Dépendances principales

```yaml
google_fonts: ^6.1.0        # Polices Poppins
fl_chart: ^0.66.2           # Graphiques de prix
cached_network_image: ^3.3.1 # Images avec cache
provider: ^6.1.1            # Gestion d'état
image_picker: ^1.0.7        # Sélection photos
intl: ^0.19.0               # Formatage prix/dates
```

---

## 🎨 Design System

### Couleurs
```dart
primary:      #2D6A4F  (Vert foncé)
primaryLight: #52B788  (Vert clair)
accent:       #D8F3DC  (Vert très clair)
orange:       #E76F51  (Accent chaud)
yellow:       #F4A261  (Étoiles/Rating)
```

### Typographie
- Police principale : **Poppins** (Google Fonts)
- Titres : Poppins Bold 700
- Corps : Poppins Regular 400

---

## 🗂️ Structure du projet

```
lib/
├── main.dart                          # Point d'entrée + routes
├── theme/
│   └── app_theme.dart                 # Couleurs, thème Material
├── models/
│   └── models.dart                    # Product, User, Message...
├── data/
│   └── app_data.dart                  # Données de démonstration
└── screens/
    ├── splash_screen.dart
    ├── login_screen.dart
    ├── main_screen.dart               # Navigation principale
    ├── home_screen.dart
    ├── create_announcement_screen.dart
    ├── market_pulse_screen.dart
    ├── product_detail_screen.dart
    ├── profile_screen.dart
    └── chat_screen.dart
```

---

## 🔧 Personnalisation

### Changer les données
Modifiez `lib/data/app_data.dart` pour :
- Ajouter/modifier des produits
- Changer les vendeurs
- Mettre à jour les prix du marché

### Connecter une API réelle
Remplacez les données statiques dans `app_data.dart` par des appels HTTP :
```dart
// Exemple avec http package
import 'package:http/http.dart' as http;

final response = await http.get(
  Uri.parse('https://votre-api.com/products'),
);
```

### Changer les couleurs
Modifiez `lib/theme/app_theme.dart` → classe `AppColors`.

---

## 📌 Fonctionnalités

- ✅ Splash screen animé
- ✅ Authentification (login UI)
- ✅ Catalogue produits avec filtres par catégorie
- ✅ Alerte prix en temps réel
- ✅ Création d'annonce step-by-step
- ✅ Market Pulse avec graphiques fl_chart
- ✅ Carte de distribution (placeholder)
- ✅ Fiche produit détaillée avec commande
- ✅ Profil vendeur avec statistiques
- ✅ Messagerie instantanée
- ✅ Navigation bottom bar avec badge

---

## 📄 Prochaines étapes recommandées

1. **Backend** : Connecter Firebase ou une API REST
2. **Authentification** : Intégrer Firebase Auth / SMS OTP
3. **Paiements** : Intégrer MVola / Orange Money
4. **Carte** : Intégrer Google Maps ou flutter_map
5. **Notifications push** : Firebase Cloud Messaging
6. **Localisation** : Malagasy + Français

---

*Développé pour le marché agricole malgache 🇲🇬*
