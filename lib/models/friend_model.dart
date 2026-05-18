class FriendModel {
  final String id;
  final String name;
  final String avatar;
  final bool selected;
  final DateTime createdAt;

  FriendModel({
    required this.id,
    required this.name,
    required this.avatar,
    this.selected = false,
    required this.createdAt,
  });

  factory FriendModel.fromJson(Map<String, dynamic> json) {
    return FriendModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      avatar: json['avatar'] ?? '',
      selected: json['selected'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatar': avatar,
      'selected': selected,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  FriendModel copyWith({bool? selected}) {
    return FriendModel(
      id: id,
      name: name,
      avatar: avatar,
      selected: selected ?? this.selected,
      createdAt: createdAt,
    );
  }
}

// Mock friends for add friends screen
List<FriendModel> mockFriends = [
  FriendModel(
    id: 'friend_1',
    name: 'Pena Valdez',
    avatar: 'assets/images/014.png',
    selected: false,
    createdAt: DateTime(2020, 1, 1),
  ),
  FriendModel(
    id: 'friend_2',
    name: 'Gil Hajoon',
    avatar: 'assets/images/015.png',
    selected: true,
    createdAt: DateTime(2020, 1, 1),
  ),
  FriendModel(
    id: 'friend_3',
    name: 'Fitzgerald',
    avatar: 'assets/images/016.png',
    selected: false,
    createdAt: DateTime(2020, 1, 1),
  ),
  FriendModel(
    id: 'friend_4',
    name: 'Kerri Barber',
    avatar: 'assets/images/017.png',
    selected: true,
    createdAt: DateTime(2020, 1, 1),
  ),
  FriendModel(
    id: 'friend_5',
    name: 'White Castaneda',
    avatar: 'assets/images/018.png',
    selected: false,
    createdAt: DateTime(2020, 1, 1),
  ),
];

// Guide model for explore screen
class GuideModel {
  final String id;
  final String name;
  final String location;
  final String image;
  final double rating;
  final int trips;

  GuideModel({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    this.rating = 5.0,
    this.trips = 0,
  });

  factory GuideModel.fromJson(Map<String, dynamic> json) {
    return GuideModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      image: json['image'] ?? '',
      rating: json['rating']?.toDouble() ?? 5.0,
      trips: json['trips'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'image': image,
      'rating': rating,
      'trips': trips,
    };
  }
}

// Mock guides
List<GuideModel> mockGuides = [
  GuideModel(
    id: 'guide_1',
    name: 'Tuan Tran',
    location: 'Da Nang, Vietnam',
    image: 'assets/images/014.png',
    rating: 4.8,
    trips: 120,
  ),
  GuideModel(
    id: 'guide_2',
    name: 'Emmy',
    location: 'Hanoi, Vietnam',
    image: 'assets/images/015.png',
    rating: 4.9,
    trips: 85,
  ),
  GuideModel(
    id: 'guide_3',
    name: 'Linh Hana',
    location: 'Da Nang, Vietnam',
    image: 'assets/images/016.png',
    rating: 4.7,
    trips: 65,
  ),
  GuideModel(
    id: 'guide_4',
    name: 'Khai Ho',
    location: 'Ho Chi Minh, Vietnam',
    image: 'assets/images/017.png',
    rating: 4.6,
    trips: 95,
  ),
  GuideModel(
    id: 'guide_5',
    name: 'Anna Kim',
    location: 'Seoul, Korea',
    image: 'assets/images/018.png',
    rating: 4.9,
    trips: 150,
  ),
  GuideModel(
    id: 'guide_6',
    name: 'Raj Patel',
    location: 'Bangkok, Thailand',
    image: 'assets/images/019.png',
    rating: 4.5,
    trips: 70,
  ),
  GuideModel(
    id: 'guide_7',
    name: 'Maria Lopez',
    location: 'Manila, Philippines',
    image: 'assets/images/020.png',
    rating: 4.8,
    trips: 110,
  ),
  GuideModel(
    id: 'guide_8',
    name: 'John Lee',
    location: 'Singapore',
    image: 'assets/images/021.png',
    rating: 4.7,
    trips: 90,
  ),
];

// Experience model for explore screen
class ExperienceModel {
  final String id;
  final String title;
  final String location;
  final String image;
  final double price;
  final double rating;
  final int reviews;

  ExperienceModel({
    required this.id,
    required this.title,
    required this.location,
    required this.image,
    this.price = 0,
    this.rating = 5.0,
    this.reviews = 0,
  });

  factory ExperienceModel.fromJson(Map<String, dynamic> json) {
    return ExperienceModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      location: json['location'] ?? '',
      image: json['image'] ?? '',
      price: json['price']?.toDouble() ?? 0,
      rating: json['rating']?.toDouble() ?? 5.0,
      reviews: json['reviews'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'location': location,
      'image': image,
      'price': price,
      'rating': rating,
      'reviews': reviews,
    };
  }
}

// Mock experiences
List<ExperienceModel> mockExperiences = [
  ExperienceModel(
    id: 'exp_1',
    title: '2 Hour Bicycle Tour',
    location: 'Hoi An, Vietnam',
    image: 'assets/images/hoian.png',
    price: 25,
    rating: 4.8,
    reviews: 120,
  ),
  ExperienceModel(
    id: 'exp_2',
    title: '1 day at Bana Hill',
    location: 'Bana, Vietnam',
    image: 'assets/images/image.png',
    price: 50,
    rating: 4.5,
    reviews: 85,
  ),
  ExperienceModel(
    id: 'exp_3',
    title: 'Cooking Class',
    location: 'Hanoi, Vietnam',
    image: 'assets/images/022.png',
    price: 35,
    rating: 4.9,
    reviews: 200,
  ),
  ExperienceModel(
    id: 'exp_4',
    title: 'Night Market Tour',
    location: 'Ho Chi Minh',
    image: 'assets/images/023.png',
    price: 20,
    rating: 4.6,
    reviews: 65,
  ),
  ExperienceModel(
    id: 'exp_5',
    title: 'Boat Trip',
    location: 'Ha Long Bay',
    image: 'assets/images/024.png',
    price: 45,
    rating: 4.7,
    reviews: 150,
  ),
];
