class ServiceMan {
  final String name;
  final String imageUrl;
  final double rating;
  final String specialty;
  final String id;


  ServiceMan({
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.specialty,
    required this.id,
  });

   factory ServiceMan.fromJson(Map<String, dynamic> json) {
    return ServiceMan(
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      specialty: json['specialty'] as String,
      id: json['id'] as String,
    );
  }
}