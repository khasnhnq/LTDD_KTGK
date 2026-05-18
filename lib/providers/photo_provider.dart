import 'package:flutter/material.dart';
import '../models/photo_model.dart';
import '../services/api_service.dart';

class PhotoProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<PhotoModel> _photos = [];
  List<PhotoModel> _selectedPhotos = [];
  bool _isLoading = false;
  String? _error;

  List<PhotoModel> get photos => _photos;
  List<PhotoModel> get selectedPhotos => _selectedPhotos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Load user photos
  Future<void> loadUserPhotos(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _photos = await _apiService.getUserPhotos(userId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Upload photo
  Future<PhotoModel?> uploadPhoto(String path) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final photo = await _apiService.uploadPhoto(path);
      _photos.insert(0, photo);
      _isLoading = false;
      notifyListeners();
      return photo;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  /// Upload multiple photos
  Future<List<PhotoModel>> uploadPhotos(List<String> paths) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final uploaded = await _apiService.uploadPhotos(paths);
      _photos.insertAll(0, uploaded);
      _isLoading = false;
      notifyListeners();
      return uploaded;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return [];
    }
  }

  /// Delete photo
  Future<bool> deletePhoto(String photoId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _apiService.deletePhoto(photoId);
      if (result) {
        _photos.removeWhere((p) => p.id == photoId);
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

  /// Toggle photo selection (for add photos screen)
  void togglePhotoSelection(String photoId) {
    final index = _photos.indexWhere((p) => p.id == photoId);
    if (index != -1) {
      final photo = _photos[index];
      final isSelected = !photo.selected;
      _photos[index] = photo.copyWith(selected: isSelected);
      
      if (isSelected) {
        _selectedPhotos.add(_photos[index]);
      } else {
        _selectedPhotos.removeWhere((p) => p.id == photoId);
      }
      notifyListeners();
    }
  }

  /// Clear selected photos
  void clearSelection() {
    _selectedPhotos = [];
    for (var i = 0; i < _photos.length; i++) {
      _photos[i] = _photos[i].copyWith(selected: false);
    }
    notifyListeners();
  }
}
