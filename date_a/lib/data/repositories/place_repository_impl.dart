import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/place_entity.dart';
import '../../domain/repositories/place_repository.dart';
import '../models/place_model.dart';

class PlaceRepositoryImpl implements PlaceRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  @override
  Future<List<PlaceEntity>> getPlacesByBudget(double maxPrice) async {
    // 1. Ejecutamos la consulta. Supabase devuelve una lista de mapas.
    final List<dynamic> data = await _supabase
        .from('places')
        .select()
        .lte('average_price', maxPrice);

    // 2. Mapeamos de forma explícita para evitar errores de tipo 'dynamic'
    return data.map((item) => PlaceModel.fromJson(item as Map<String, dynamic>)).toList();
  }
}