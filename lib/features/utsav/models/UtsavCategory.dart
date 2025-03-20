class UtsavCategory {
  final String id;
  final String name;
  final String imagePath;
  final String? description;

  UtsavCategory({
    required this.id,
    required this.name,
    required this.imagePath,
    this.description,
  });
}
