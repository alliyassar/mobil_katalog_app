class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}

class MockData {
  static List<String> categories = ["All", "Smartphones", "Laptops", "Audio"];

  static List<Product> products = [
    Product(
      id: "1",
      name: "iPhone 15 Pro",
      description: "Titanium design, A17 Pro chip, Action button, and USB-C.",
      price: 999.0,
      imageUrl: "https://vscodemasters.com/assets/iphone15.png", // Daha stabil link
      category: "Smartphones",
    ),
    Product(
      id: "2",
      name: "MacBook Pro 14",
      description: "M3 chip, Liquid Retina XDR display, and amazing battery life.",
      price: 1599.0,
      imageUrl: "https://vscodemasters.com/assets/macbook.png",
      category: "Laptops",
    ),
    Product(
      id: "3",
      name: "AirPods Max",
      description: "High-fidelity audio, Active Noise Cancellation, and Transparency mode.",
      price: 549.0,
      imageUrl: "https://vscodemasters.com/assets/airpods.png",
      category: "Audio",
    ),
    Product(
      id: "4",
      name: "iPad Pro",
      description: "The ultimate iPad experience with the breakthrough M2 chip.",
      price: 799.0,
      imageUrl: "https://vscodemasters.com/assets/ipad.png",
      category: "Laptops",
    ),
  ];
}