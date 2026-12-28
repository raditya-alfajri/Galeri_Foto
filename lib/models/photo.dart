class Photo {
  final int id;
  final String title;
  final String? description;
  final String ImageUrl;
  final String ImagePath;
  final DateTime createdAt;

  const Photo({
    required this.id,
    required this.title,
    this.description,
    required this.ImageUrl,
    required this.ImagePath,
    required this.createdAt,
  });

  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      id: (map['id'] as num).toInt(),
      title: map['title'] as String,
      description: map['description'] as String?,
      ImageUrl: map['Image_url'] as String,
      ImagePath: map['image_path'] as String,
      createdAt: DateTime.parse(map['create_at'] as String),
    );
  }
}