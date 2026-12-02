class Book {
  int id;
  String title;
  String description;
  String authorName;
  String imageUrl;
  double rating;
  double price;

  Book({
    required this.id,
    required this.title,
    required this.description,
    required this.authorName,
    required this.imageUrl,
    required this.rating,
    required this.price,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      authorName: json['authorName'],
      imageUrl: json['imageUrl'],
      rating: (json['rating'] as num).toDouble(),
      price: (json['price'] as num).toDouble(),
    );
  }
}
