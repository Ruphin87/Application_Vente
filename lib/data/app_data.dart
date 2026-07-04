import '../models/models.dart';

class AppData {
  static const List<Product> products = [
    Product(
      id: '1',
      name: 'Vanille Bourbon Noire TK',
      category: 'Epices & Aromates',
      price: 285000,
      unit: 'kg',
      region: 'SAVA, Madagascar',
      seller: 'Jean-Pierre Raharison',
      rating: 4.8,
      reviewCount: 127,
      imageUrl: 'https://images.unsplash.com/photo-1610725663727-84cec7bef3f2?w=400',
      description:
          'Vanille Bourbon de qualité supérieure cultivée dans la région SAVA. Gousses longues et charnues, très aromatiques. Idéale pour la pâtisserie et la confiserie haut de gamme. Cultivée selon une tradition ancestrale malgache, cette vanille bénéficie d\'un terroir exceptionnel alliant humidité tropicale et sol volcanique.',
      isCertified: true,
      origin: 'Antalaha, SAVA',
      weight: 1.0,
    ),
    Product(
      id: '2',
      name: 'Litchi de Saison',
      category: 'Fruits Tropicaux',
      price: 2000,
      unit: 'kg',
      region: 'Tamatave, Madagascar',
      seller: 'Marie Rakoto',
      rating: 4.5,
      reviewCount: 89,
      imageUrl: 'https://images.unsplash.com/photo-1620316260975-0e1b9df0e2bc?w=400',
      description:
          'Litchis frais de la côte Est malgache. Sucrés et juteux, récoltés à maturité optimale. Disponibles de novembre à janvier.',
      isCertified: false,
      origin: 'Toamasina',
      weight: 1.0,
    ),
    Product(
      id: '3',
      name: 'Vanille en Direct',
      category: 'Epices & Aromates',
      price: 220000,
      unit: 'kg',
      region: 'SAVA, Madagascar',
      seller: 'Cooperative SAVA',
      rating: 4.7,
      reviewCount: 203,
      imageUrl: 'https://images.unsplash.com/photo-1599909534534-29e98a6e7c62?w=400',
      description: 'Vanille fraîche directement des producteurs. Sans intermédiaire pour un meilleur prix.',
      isCertified: true,
      origin: 'Sambava',
      weight: 1.0,
    ),
    Product(
      id: '4',
      name: 'Café Robusta Bio',
      category: 'Café & Thé',
      price: 18000,
      unit: 'kg',
      region: 'Fianarantsoa, Madagascar',
      seller: 'Andriana Coffee',
      rating: 4.6,
      reviewCount: 156,
      imageUrl: 'https://images.unsplash.com/photo-1447933601403-0c6688de566e?w=400',
      description:
          'Café Robusta cultivé en altitude dans les hautes terres malgaches. Notes chocolatées et terreux. Agriculture biologique certifiée.',
      isCertified: true,
      origin: 'Fianarantsoa',
      weight: 1.0,
    ),
    Product(
      id: '5',
      name: 'Girofle Séché Premium',
      category: 'Epices & Aromates',
      price: 45000,
      unit: 'kg',
      region: 'Antalaha, Madagascar',
      seller: 'Rivo Spices',
      rating: 4.4,
      reviewCount: 67,
      imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
      description:
          'Clous de girofle séchés naturellement. Arôme puissant et parfum intense. Utilisés en gastronomie et pharmacopée traditionnelle.',
      isCertified: false,
      origin: 'Antalaha',
      weight: 1.0,
    ),
    Product(
      id: '6',
      name: 'Poivre Noir Sauvage',
      category: 'Epices & Aromates',
      price: 32000,
      unit: 'kg',
      region: 'Toliara, Madagascar',
      seller: 'Sud Epices',
      rating: 4.9,
      reviewCount: 44,
      imageUrl: 'https://images.unsplash.com/photo-1583653507573-2b0bfd65c16b?w=400',
      description:
          'Poivre noir sauvage de Madagascar. Goût intense et complexe. Récolte manuelle traditionnelle en forêt.',
      isCertified: true,
      origin: 'Toliara',
      weight: 1.0,
    ),
  ];

  static const List<UserModel> sellers = [
    UserModel(
      id: 'u1',
      name: 'Jean-Pierre Raharison',
      location: 'Antalaha, SAVA — Madagascar',
      avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      followers: 1200,
      following: 48,
      products: 16,
      rating: 4.8,
      reviewCount: 127,
      isCertified: true,
      totalSales: 1050000,
      monthRevenue: 1240000,
      badges: ['Top Vendeur', 'Certifié Bio', 'Livraison Rapide'],
    ),
  ];

  static const List<MarketData> marketData = [
    MarketData(product: 'Vanille', price: 285000, change: 3.2, trend: 'up'),
    MarketData(product: 'Café', price: 18000, change: -1.5, trend: 'down'),
    MarketData(product: 'Girofle', price: 45000, change: 5.8, trend: 'up'),
    MarketData(product: 'Litchi', price: 2000, change: 0.5, trend: 'up'),
    MarketData(product: 'Poivre', price: 32000, change: -0.8, trend: 'down'),
  ];

  static const List<Conversation> conversations = [
    Conversation(
      id: 'c1',
      contactName: 'Marie Rakoto',
      contactAvatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
      lastMessage: 'Bonjour, est-ce que vous livrez à Tana ?',
      lastTime: DateTime.now(),
      unreadCount: 2,
      isOnline: true,
    ),
    Conversation(
      id: 'c2',
      contactName: 'Rivo Andriantsoa',
      contactAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
      lastMessage: 'Merci pour la commande !',
      lastTime: DateTime.now().subtract(const Duration(hours: 1)),
      unreadCount: 0,
      isOnline: false,
    ),
  ];

  static final List<Map<String, dynamic>> conversationList = [
    {
      'id': 'c1',
      'name': 'Marie Rakoto',
      'avatar': 'MR',
      'lastMessage': 'Bonjour, est-ce que vous livrez à Tana ?',
      'time': '14:32',
      'unread': 2,
      'isOnline': true,
      'color': 0xFF52B788,
    },
    {
      'id': 'c2',
      'name': 'Rivo Andriantsoa',
      'avatar': 'RA',
      'lastMessage': 'Merci pour la livraison rapide !',
      'time': '13:15',
      'unread': 0,
      'isOnline': true,
      'color': 0xFF457B9D,
    },
    {
      'id': 'c3',
      'name': 'Hanta Rasolofo',
      'avatar': 'HR',
      'lastMessage': 'Quel est le prix minimum pour 5kg ?',
      'time': 'Hier',
      'unread': 1,
      'isOnline': false,
      'color': 0xFFE76F51,
    },
    {
      'id': 'c4',
      'name': 'Cooperative SAVA',
      'avatar': 'CS',
      'lastMessage': 'Nous avons un nouveau stock disponible',
      'time': 'Hier',
      'unread': 0,
      'isOnline': false,
      'color': 0xFFD8A020,
    },
    {
      'id': 'c5',
      'name': 'Jean-Baptiste',
      'avatar': 'JB',
      'lastMessage': 'Accord de principe trouvé !',
      'time': 'Lun',
      'unread': 0,
      'isOnline': false,
      'color': 0xFF6C63FF,
    },
  ];

  static final List<Map<String, dynamic>> chatMessages = [
    {
      'isMe': false,
      'text': 'Bonjour ! Je suis intéressé par votre Vanille Bourbon.',
      'time': '14:20',
    },
    {
      'isMe': true,
      'text': 'Bonjour ! Oui bien sûr, quelle quantité souhaitez-vous ?',
      'time': '14:22',
    },
    {
      'isMe': false,
      'text': 'J\'aurais besoin de 5kg environ. Est-ce que vous livrez à Antananarivo ?',
      'time': '14:25',
    },
    {
      'isMe': true,
      'text': 'Oui, nous livrons dans tout Madagascar. Le délai est de 3-5 jours ouvrables pour Tana.',
      'time': '14:27',
    },
    {
      'isMe': false,
      'text': 'Parfait ! Et quel est le prix pour 5kg avec la livraison ?',
      'time': '14:30',
    },
    {
      'isMe': true,
      'text': 'Pour 5kg de Vanille Bourbon : 1.425.000 Ar + 25.000 Ar de frais de livraison. Soit 1.450.000 Ar au total.',
      'time': '14:32',
    },
    {
      'isMe': false,
      'text': 'Bonjour, est-ce que vous livrez à Tana ?',
      'time': '14:32',
    },
  ];

  static const List<String> categories = [
    'Tous',
    'Epices',
    'Fruits',
    'Légumes',
    'Café & Thé',
    'Céréales',
    'Bio',
  ];

  static const List<Map<String, dynamic>> priceHistory = [
    {'month': 'Jan', 'price': 260000.0},
    {'month': 'Fév', 'price': 255000.0},
    {'month': 'Mar', 'price': 270000.0},
    {'month': 'Avr', 'price': 265000.0},
    {'month': 'Mai', 'price': 275000.0},
    {'month': 'Jun', 'price': 285000.0},
  ];
}
