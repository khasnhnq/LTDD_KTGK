import 'package:flutter/material.dart';
import '../models/journey_model.dart';
import '../models/friend_model.dart';
import '../services/api_service.dart';

class ExploreProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<JourneyModel> _topJourneys = [];
  List<GuideModel> _bestGuides = [];
  List<ExperienceModel> _topExperiences = [];

  List<JourneyModel> _searchJourneys = [];
  List<GuideModel> _searchGuides = [];
  List<ExperienceModel> _searchExperiences = [];

  bool _isLoading = false;
  bool _isSearching = false;
  String? _error;

  List<JourneyModel> get topJourneys => _topJourneys;
  List<GuideModel> get bestGuides => _bestGuides;
  List<ExperienceModel> get topExperiences => _topExperiences;

  List<JourneyModel> get searchJourneys => _searchJourneys;
  List<GuideModel> get searchGuides => _searchGuides;
  List<ExperienceModel> get searchExperiences => _searchExperiences;

  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String? get error => _error;

  /// Load all explore data
  Future<void> loadExploreData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _apiService.getTopJourneys(),
        _apiService.getBestGuides(),
        _apiService.getTopExperiences(),
      ]);

      _topJourneys = results[0] as List<JourneyModel>;
      _bestGuides = results[1] as List<GuideModel>;
      _topExperiences = results[2] as List<ExperienceModel>;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

/// Search journeys by query
  Future<void> searchJourneysByQuery(String query) async {
    if (query.isEmpty) {
      _searchJourneys = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    try {
      _searchJourneys = await _apiService.searchJourneys(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  /// Search guides by query
  Future<void> searchGuidesByQuery(String query) async {
    if (query.isEmpty) {
      _searchGuides = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    try {
      _searchGuides = await _apiService.searchGuides(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  /// Search experiences by query
  Future<void> searchExperiencesByQuery(String query) async {
    if (query.isEmpty) {
      _searchExperiences = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    try {
      _searchExperiences = await _apiService.searchExperiences(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  /// Unified search for all content types
  Future<void> search(String query) async {
    if (query.isEmpty) {
      _searchJourneys = [];
      _searchGuides = [];
      _searchExperiences = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    try {
      final results = await Future.wait([
        _apiService.searchJourneys(query),
        _apiService.searchGuides(query),
        _apiService.searchExperiences(query),
      ]);

      _searchJourneys = results[0] as List<JourneyModel>;
      _searchGuides = results[1] as List<GuideModel>;
      _searchExperiences = results[2] as List<ExperienceModel>;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  /// Clear search results
  void clearSearch() {
    _searchJourneys = [];
    _searchGuides = [];
    _searchExperiences = [];
    notifyListeners();
  }

  /// Clear all data
  void clear() {
    _topJourneys = [];
    _bestGuides = [];
    _topExperiences = [];
    _searchJourneys = [];
    _searchGuides = [];
    _searchExperiences = [];
    _error = null;
    notifyListeners();
  }
}
