class Photo {
  final int id;
  final String title;
  final String? description;
  final String ImageUrl;
  final String ImagePath;
  final DateTime createdAt;

  Photo({
    required this.id,
    required this.title,
    this.description,
    required this.ImageUrl,
    required this.ImagePath,
    required this.createdAt,
  });
}