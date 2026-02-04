import 'package:flutter/material.dart';
import '../../domain/entities/place_entity.dart';
import '../../domain/repositories/place_repository.dart';

class PlacesViewModel extends ChangeNotifier {
  final PlaceRepository repository;
  
  PlacesViewModel({required this.repository});

  List<PlaceEntity> _places = [];
  List<PlaceEntity> get places => _places;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchPlaces(double budget) async {
    _isLoading = true;
    notifyListeners();

    try {
      _places = await repository.getPlacesByBudget(budget);
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}