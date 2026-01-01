class Product {
  final String id;
  final String name;
  final String category; // 'Chairs', 'Tables', 'Sofas', 'Lamps'
  final double price;
  final String description;
  final String image2D;        
  final String model3DPath;    
  final bool isPopular;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.image2D,
    required this.model3DPath,
    this.isPopular = false,
  });
}