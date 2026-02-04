import '../../domain/entities/place_entity.dart';

class PlaceModel extends PlaceEntity {
  PlaceModel({
    required super.id,
    required super.name,
    required super.category,
    required super.price,
    required super.isIndoor,
    super.imageUrl,
  });

  // La magia: Convierte el mapa de Supabase a nuestro objeto
  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: (json['average_price'] as num).toDouble(),
      isIndoor: json['is_indoor'],
      imageUrl: json['image_url'],
    );
  }
}