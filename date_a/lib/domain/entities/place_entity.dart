class PlaceEntity {
  final int id;
  final String name;
  final String category;
  final double price;
  final bool isIndoor;
  final String? imageUrl;

  PlaceEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.isIndoor,
    this.imageUrl,
  });
}