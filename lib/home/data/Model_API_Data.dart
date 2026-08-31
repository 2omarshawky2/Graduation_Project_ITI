class ModelApiData {
  final int id ;
  final String title;
  final num price;
  final String description;
  final List<String> images; 
  final String category ;
  final dynamic rating; 
  final List<dynamic> reviews;
  bool isFavorite;

  ModelApiData({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.images,
    required this.category,
    this.rating, 
    required this.reviews,  
    this.isFavorite = false, 
    
  });

  factory ModelApiData.fromjon(Map<String, dynamic> json) {
    return ModelApiData(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      description: json['description'],
      images: List<String>.from(json['images']), 
      category: json['category'], 
      rating: json['rating'] ?? 0.0, 
      reviews: json['reviews'] ?? [],
    );
  }
}