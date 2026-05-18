import 'package:flutter/material.dart';
import '../models/location_model.dart';
import '../services/api_service.dart';

class LocationProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<LocationModel> _locations = [];
  bool _isLoading = false;
  String? _error;

  List<LocationModel> get locations => _locations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Load popular locations
  Future<void> loadLocations() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _locations = await _apiService.getPopularLocations();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Search locations
  Future<void> searchLocations(String query) async {
    if (query.isEmpty) {
      await loadLocations();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      _locations = await _apiService.searchLocations(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
