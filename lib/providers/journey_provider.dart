import 'package:flutter/material.dart';
import '../models/journey_model.dart';
import '../services/api_service.dart';

class JourneyProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<JourneyModel> _userJourneys = [];
  List<JourneyModel> _searchResults = [];
  bool _isLoading = false;
  String? _error;

  List<JourneyModel> get userJourneys => _userJourneys;
  List<JourneyModel> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Load user journeys
  Future<void> loadUserJourneys(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _userJourneys = await _apiService.getUserJourneys(userId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Create new journey
  Future<JourneyModel?> createJourney({
    required String title,
    required String location,
    required String country,
    required DateTime date,
    required String mainImg,
    required String sideImg1,
    required String sideImg2,
    int remainingImages = 0,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final journey = await _apiService.createJourney(
        title: title,
        location: location,
        country: country,
        date: date,
        mainImg: mainImg,
        sideImg1: sideImg1,
        sideImg2: sideImg2,
        remainingImages: remainingImages,
      );
      _userJourneys.insert(0, journey);
      _isLoading = false;
      notifyListeners();
      return journey;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  /// Delete journey
  Future<bool> deleteJourney(String journeyId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _apiService.deleteJourney(journeyId);
      if (result) {
        _userJourneys.removeWhere((j) => j.id == journeyId);
      }
      _isLoading = false;
      notifyListeners();
      return result;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Like journey
  Future<void> likeJourney(String journeyId) async {
    try {
      await _apiService.likeJourney(journeyId);
      final index = _userJourneys.indexWhere((j) => j.id == journeyId);
      if (index != -1) {
        final journey = _userJourneys[index];
        _userJourneys[index] = journey.copyWith(likes: journey.likes + 1);
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Search journeys
  Future<void> searchJourneys(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      _searchResults = await _apiService.searchJourneys(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clear search results
  void clearSearch() {
    _searchResults = [];
    notifyListeners();
  }
}
