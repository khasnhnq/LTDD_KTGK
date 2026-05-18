class JourneyModel {
  final String id;
  final String title;
  final String location;
  final String country;
  final DateTime date;
  final String mainImg;
  final String sideImg1;
  final String sideImg2;
  final int remainingImages;
  final String userId;
  final int likes;
  final DateTime createdAt;

  JourneyModel({
    required this.id,
    required this.title,
    required this.location,
    required this.country,
    required this.date,
    required this.mainImg,
    required this.sideImg1,
    required this.sideImg2,
    this.remainingImages = 0,
    required this.userId,
    this.likes = 0,
    required this.createdAt,
  });

  factory JourneyModel.fromJson(Map<String, dynamic> json) {
    return JourneyModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      location: json['location'] ?? '',
      country: json['country'] ?? '',
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
      mainImg: json['mainImg'] ?? '',
      sideImg1: json['sideImg1'] ?? '',
      sideImg2: json['sideImg2'] ?? '',
      remainingImages: json['remainingImages'] ?? 0,
      userId: json['userId'] ?? '',
      likes: json['likes'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'location': location,
      'country': country,
      'date': date.toIso8601String(),
      'mainImg': mainImg,
      'sideImg1': sideImg1,
      'sideImg2': sideImg2,
      'remainingImages': remainingImages,
      'userId': userId,
      'likes': likes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  JourneyModel copyWith({
    String? title,
    String? location,
    String? country,
    DateTime? date,
    String? mainImg,
    String? sideImg1,
    String? sideImg2,
    int? remainingImages,
    int? likes,
  }) {
    return JourneyModel(
      id: id,
      title: title ?? this.title,
      location: location ?? this.location,
      country: country ?? this.country,
      date: date ?? this.date,
      mainImg: mainImg ?? this.mainImg,
      sideImg1: sideImg1 ?? this.sideImg1,
      sideImg2: sideImg2 ?? this.sideImg2,
      remainingImages: remainingImages ?? this.remainingImages,
      userId: userId,
      likes: likes ?? this.likes,
      createdAt: createdAt,
    );
  }
}

// Mock journeys data
List<JourneyModel> mockJourneys = [
  JourneyModel(
    id: 'journey_1',
    title: 'A memory in Danang',
    location: 'Danang',
    country: 'Vietnam',
    date: DateTime(2020, 1, 20),
    mainImg: 'assets/images/07.png',
    sideImg1: 'assets/images/08.png',
    sideImg2: 'assets/images/09.png',
    remainingImages: 0,
    userId: 'user_1',
    likes: 234,
    createdAt: DateTime(2020, 1, 20),
  ),
  JourneyModel(
    id: 'journey_2',
    title: 'Sapa in spring',
    location: 'Sapa',
    country: 'Vietnam',
    date: DateTime(2021, 3, 15),
    mainImg: 'assets/images/010.png',
    sideImg1: 'assets/images/011.png',
    sideImg2: 'assets/images/012.png',
    remainingImages: 6,
    userId: 'user_1',
    likes: 189,
    createdAt: DateTime(2021, 3, 15),
  ),
];

// Mock explore journeys
List<JourneyModel> mockExploreJourneys = [
  JourneyModel(
    id: 'explore_1',
    title: 'Da Nang - Ba Na - Hoi An',
    location: 'Da Nang',
    country: 'Vietnam',
    date: DateTime(2020, 5, 1),
    mainImg: 'assets/images/001.png',
    sideImg1: 'assets/images/001.png',
    sideImg2: 'assets/images/001.png',
    remainingImages: 0,
    userId: 'user_2',
    likes: 450,
    createdAt: DateTime(2020, 5, 1),
  ),
  JourneyModel(
    id: 'explore_2',
    title: 'Thailand',
    location: 'Bangkok',
    country: 'Thailand',
    date: DateTime(2020, 6, 1),
    mainImg: 'assets/images/002.png',
    sideImg1: 'assets/images/002.png',
    sideImg2: 'assets/images/002.png',
    remainingImages: 0,
    userId: 'user_3',
    likes: 320,
    createdAt: DateTime(2020, 6, 1),
  ),
  JourneyModel(
    id: 'explore_3',
    title: 'Ha Long Bay Adventure',
    location: 'Ha Long',
    country: 'Vietnam',
    date: DateTime(2020, 7, 1),
    mainImg: 'assets/images/003.png',
    sideImg1: 'assets/images/003.png',
    sideImg2: 'assets/images/003.png',
    remainingImages: 0,
    userId: 'user_4',
    likes: 280,
    createdAt: DateTime(2020, 7, 1),
  ),
  JourneyModel(
    id: 'explore_4',
    title: 'Hoi An Ancient Town',
    location: 'Hoi An',
    country: 'Vietnam',
    date: DateTime(2020, 8, 1),
    mainImg: 'assets/images/004.png',
    sideImg1: 'assets/images/004.png',
    sideImg2: 'assets/images/004.png',
    remainingImages: 0,
    userId: 'user_5',
    likes: 510,
    createdAt: DateTime(2020, 8, 1),
  ),
  JourneyModel(
    id: 'explore_5',
    title: 'Sapa Trekking',
    location: 'Sapa',
    country: 'Vietnam',
    date: DateTime(2020, 9, 1),
    mainImg: 'assets/images/005.png',
    sideImg1: 'assets/images/005.png',
    sideImg2: 'assets/images/005.png',
    remainingImages: 0,
    userId: 'user_6',
    likes: 195,
    createdAt: DateTime(2020, 9, 1),
  ),
];
