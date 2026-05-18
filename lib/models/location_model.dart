class LocationModel {
  final String id;
  final String name;
  final String country;
  final String image;
  final double? lat;
  final double? lng;
  final int? popularity;
  final DateTime createdAt;

  LocationModel({
    required this.id,
    required this.name,
    required this.country,
    required this.image,
    this.lat,
    this.lng,
    this.popularity = 0,
    required this.createdAt,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      image: json['image'] ?? '',
      lat: json['lat']?.toDouble(),
      lng: json['lng']?.toDouble(),
      popularity: json['popularity'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'country': country,
      'image': image,
      'lat': lat,
      'lng': lng,
      'popularity': popularity,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

// Mock locations
List<LocationModel> mockLocations = [
  LocationModel(
    id: 'loc_1',
    name: 'Hoi An',
    country: 'Vietnam',
    image: 'assets/images/001.png',
    lat: 15.8801,
    lng: 108.3380,
    popularity: 95,
    createdAt: DateTime(2020, 1, 1),
  ),
  LocationModel(
    id: 'loc_2',
    name: 'Da Nang',
    country: 'Vietnam',
    image: 'assets/images/002.png',
    lat: 16.0544,
    lng: 108.2022,
    popularity: 90,
    createdAt: DateTime(2020, 1, 1),
  ),
  LocationModel(
    id: 'loc_3',
    name: 'Hue',
    country: 'Vietnam',
    image: 'assets/images/003.jpg',
    lat: 16.0544,
    lng: 107.9059,
    popularity: 85,
    createdAt: DateTime(2020, 1, 1),
  ),
  LocationModel(
    id: 'loc_4',
    name: 'Ho Chi Minh',
    country: 'Vietnam',
    image: 'assets/images/004.jpg',
    lat: 10.8231,
    lng: 106.6297,
    popularity: 88,
    createdAt: DateTime(2020, 1, 1),
  ),
  LocationModel(
    id: 'loc_5',
    name: 'Hanoi',
    country: 'Vietnam',
    image: 'assets/images/005.jpg',
    lat: 21.0285,
    lng: 105.8542,
    popularity: 92,
    createdAt: DateTime(2020, 1, 1),
  ),
];
