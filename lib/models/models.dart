// Product model
class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String unit;
  final String region;
  final String seller;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final String description;
  final bool isCertified;
  final String origin;
  final double weight;
  final bool isAvailable;
  final String sellerAvatar;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.region,
    required this.seller,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.description,
    required this.isCertified,
    required this.origin,
    required this.weight,
    this.isAvailable = true,
    this.sellerAvatar = '',
  });
}

// User/Seller model
class UserModel {
  final String id;
  final String name;
  final String location;
  final String avatar;
  final int followers;
  final int following;
  final int products;
  final double rating;
  final int reviewCount;
  final bool isCertified;
  final double totalSales;
  final double monthRevenue;
  final List<String> badges;

  const UserModel({
    required this.id,
    required this.name,
    required this.location,
    required this.avatar,
    required this.followers,
    required this.following,
    required this.products,
    required this.rating,
    required this.reviewCount,
    required this.isCertified,
    required this.totalSales,
    required this.monthRevenue,
    this.badges = const [],
  });
}

// Message model
class Message {
  final String id;
  final String senderId;
  final String senderName;
  final String senderAvatar;
  final String text;
  final DateTime time;
  final bool isMe;
  final bool isRead;

  const Message({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderAvatar,
    required this.text,
    required this.time,
    required this.isMe,
    this.isRead = false,
  });
}

// Conversation model
class Conversation {
  final String id;
  final String contactName;
  final String contactAvatar;
  final String lastMessage;
  final DateTime lastTime;
  final int unreadCount;
  final bool isOnline;

  const Conversation({
    required this.id,
    required this.contactName,
    required this.contactAvatar,
    required this.lastMessage,
    required this.lastTime,
    required this.unreadCount,
    this.isOnline = false,
  });
}

// Market data model
class MarketData {
  final String product;
  final double price;
  final double change;
  final String trend;

  const MarketData({
    required this.product,
    required this.price,
    required this.change,
    required this.trend,
  });
}
