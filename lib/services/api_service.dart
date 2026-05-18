import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import '../models/journey_model.dart';
import '../models/photo_model.dart';
import '../models/message_model.dart';
import '../models/notification_model.dart';
import '../models/location_model.dart';
import '../models/friend_model.dart';
import '../models/product_model.dart';


class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final Uuid _uuid = const Uuid();

  // ============ PRODUCT APIs (mock) ============
  final List<ProductModel> mockProducts = [];


  // Simulate network delay
  Future<void> _simulateDelay() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  // ============ USER APIs ============

  /// Get current user profile
  Future<UserModel> getCurrentUser() async {
    await _simulateDelay();
    return currentUser;
  }

  /// Update user profile
  Future<UserModel> updateUserProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? avatar,
    String? coverImage,
    String? bio,
  }) async {
    await _simulateDelay();
    currentUser = currentUser.copyWith(
      firstName: firstName,
      lastName: lastName,
      email: email,
      avatar: avatar,
      coverImage: coverImage,
      bio: bio,
    );
    return currentUser;
  }

  /// Change password
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _simulateDelay();
    // In real app, validate current password
    return true;
  }

  // ============ JOURNEY APIs ============

  /// Get user's journeys
  Future<List<JourneyModel>> getUserJourneys(String userId) async {
    await _simulateDelay();
    return mockJourneys.where((j) => j.userId == userId).toList();
  }

  /// Create new journey
  Future<JourneyModel> createJourney({
    required String title,
    required String location,
    required String country,
    required DateTime date,
    required String mainImg,
    required String sideImg1,
    required String sideImg2,
    int remainingImages = 0,
  }) async {
    await _simulateDelay();
    final journey = JourneyModel(
      id: _uuid.v4(),
      title: title,
      location: location,
      country: country,
      date: date,
      mainImg: mainImg,
      sideImg1: sideImg1,
      sideImg2: sideImg2,
      remainingImages: remainingImages,
      userId: currentUser.id,
      likes: 0,
      createdAt: DateTime.now(),
    );
    mockJourneys.insert(0, journey);
    return journey;
  }

  /// Delete journey
  Future<bool> deleteJourney(String journeyId) async {
    await _simulateDelay();
    mockJourneys.removeWhere((j) => j.id == journeyId);
    return true;
  }

  /// Like journey
  Future<void> likeJourney(String journeyId) async {
    await _simulateDelay();
    final index = mockJourneys.indexWhere((j) => j.id == journeyId);
    if (index != -1) {
      final journey = mockJourneys[index];
      mockJourneys[index] = journey.copyWith(likes: journey.likes + 1);
    }
  }

  // ============ PHOTO APIs ============

  /// Get user's photos
  Future<List<PhotoModel>> getUserPhotos(String userId) async {
    await _simulateDelay();
    return mockPhotos.where((p) => p.userId == userId).toList();
  }

  /// Upload photo (simulated)
  Future<PhotoModel> uploadPhoto(String path) async {
    await _simulateDelay();
    final photo = PhotoModel(
      id: _uuid.v4(),
      path: path,
      userId: currentUser.id,
      selected: false,
      createdAt: DateTime.now(),
    );
    mockPhotos.add(photo);
    return photo;
  }

  /// Upload multiple photos
  Future<List<PhotoModel>> uploadPhotos(List<String> paths) async {
    await _simulateDelay();
    final uploadedPhotos = <PhotoModel>[];
    for (final path in paths) {
      final photo = PhotoModel(
        id: _uuid.v4(),
        path: path,
        userId: currentUser.id,
        selected: false,
        createdAt: DateTime.now(),
      );
      mockPhotos.add(photo);
      uploadedPhotos.add(photo);
    }
    return uploadedPhotos;
  }

  /// Delete photo
  Future<bool> deletePhoto(String photoId) async {
    await _simulateDelay();
    mockPhotos.removeWhere((p) => p.id == photoId);
    return true;
  }

  // ============ SEARCH APIs ============

  /// Search journeys
  Future<List<JourneyModel>> searchJourneys(String query) async {
    await _simulateDelay();
    final lowerQuery = query.toLowerCase();
    return mockExploreJourneys
        .where((j) =>
            j.title.toLowerCase().contains(lowerQuery) ||
            j.location.toLowerCase().contains(lowerQuery) ||
            j.country.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Search locations
  Future<List<LocationModel>> searchLocations(String query) async {
    await _simulateDelay();
    final lowerQuery = query.toLowerCase();
    return mockLocations
        .where((l) =>
            l.name.toLowerCase().contains(lowerQuery) ||
            l.country.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Search guides
  Future<List<GuideModel>> searchGuides(String query) async {
    await _simulateDelay();
    final lowerQuery = query.toLowerCase();
    return mockGuides
        .where((g) =>
            g.name.toLowerCase().contains(lowerQuery) ||
            g.location.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Search experiences
  Future<List<ExperienceModel>> searchExperiences(String query) async {
    await _simulateDelay();
    final lowerQuery = query.toLowerCase();
    return mockExperiences
        .where((e) =>
            e.title.toLowerCase().contains(lowerQuery) ||
            e.location.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Search friends
  Future<List<FriendModel>> searchFriends(String query) async {
    await _simulateDelay();
    final lowerQuery = query.toLowerCase();
    return mockFriends
        .where((f) => f.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Search chats (conversation search)
  Future<List<ChatConversation>> searchChats(String query) async {
    await _simulateDelay();
    final lowerQuery = query.toLowerCase();
    return mockConversations
        .where((c) =>
            c.otherUserName.toLowerCase().contains(lowerQuery) ||
            c.lastMessage.toLowerCase().contains(lowerQuery))
        .toList();
  }

  // ============ LOCATION APIs ============

  /// Get popular locations
  Future<List<LocationModel>> getPopularLocations() async {
    await _simulateDelay();
    return mockLocations;
  }

  // ============ NOTIFICATION APIs ============

  /// Get notifications
  Future<List<NotificationModel>> getNotifications() async {
    await _simulateDelay();
    return mockNotifications;
  }

  // ============ CHAT APIs ============

  /// Get chat conversations
  Future<List<ChatConversation>> getConversations() async {
    await _simulateDelay();
    return mockConversations;
  }

  /// Get messages for a conversation
  Future<List<Map<String, dynamic>>> getMessages(String conversationId) async {
    await _simulateDelay();
    return mockMessages;
  }

  /// Send message
  Future<Map<String, dynamic>> sendMessage({
    required String text,
    String? imageUrl,
  }) async {
    await _simulateDelay();
    final message = {
      'text': text,
      'imageUrl': imageUrl,
      'isLeft': false,
    };
    mockMessages.add(message);
    return message;
  }

  // ============ FRIEND APIs ============

  /// Get friends list
  Future<List<FriendModel>> getFriends() async {
    await _simulateDelay();
    return mockFriends;
  }

  /// Toggle friend selection
  Future<List<FriendModel>> toggleFriendSelection(String friendId) async {
    await _simulateDelay();
    final index = mockFriends.indexWhere((f) => f.id == friendId);
    if (index != -1) {
      final friend = mockFriends[index];
      mockFriends[index] = friend.copyWith(selected: !friend.selected);
    }
    return mockFriends;
  }

  // ============ PRODUCT APIs ============

  /// Get products for a journey
  Future<List<ProductModel>> getProductsByJourney(String journeyId) async {
    await _simulateDelay();
    return mockProducts.where((p) => p.journeyId == journeyId).toList();
  }

  /// Create a new product (simulated)
  Future<ProductModel> createProduct({
    required String journeyId,
    required String name,
    String? description,
    required double price,
    String? image,
    String currency = 'USD',
  }) async {
    await _simulateDelay();

    final product = ProductModel(
      id: _uuid.v4(),
      journeyId: journeyId,
      name: name,
      description: description,
      price: price,
      currency: currency,
      image: image ?? 'assets/images/image.png',
      createdAt: DateTime.now(),
    );

    mockProducts.insert(0, product);
    return product;
  }

  // ============ EXPLORE APIs ============


  /// Get top journeys for explore
  Future<List<JourneyModel>> getTopJourneys() async {
    await _simulateDelay();
    return mockExploreJourneys;
  }

  /// Get best guides
  Future<List<GuideModel>> getBestGuides() async {
    await _simulateDelay();
    return mockGuides;
  }

  /// Get top experiences
  Future<List<ExperienceModel>> getTopExperiences() async {
    await _simulateDelay();
    return mockExperiences;
  }
}

// Singleton instance
final apiService = ApiService();
