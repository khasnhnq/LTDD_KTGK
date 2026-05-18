class PhotoModel {
  final String id;
  final String path;
  final String userId;
  final bool selected;
  final DateTime createdAt;

  PhotoModel({
    required this.id,
    required this.path,
    required this.userId,
    this.selected = false,
    required this.createdAt,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'] ?? '',
      path: json['path'] ?? '',
      userId: json['userId'] ?? '',
      selected: json['selected'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'path': path,
      'userId': userId,
      'selected': selected,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  PhotoModel copyWith({
    String? path,
    bool? selected,
  }) {
    return PhotoModel(
      id: id,
      path: path ?? this.path,
      userId: userId,
      selected: selected ?? this.selected,
      createdAt: createdAt,
    );
  }
}

// Mock photos data
List<PhotoModel> mockPhotos = [
  PhotoModel(
    id: 'photo_1',
    path: 'assets/images/03.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 15),
  ),
  PhotoModel(
    id: 'photo_2',
    path: 'assets/images/04.png',
    userId: 'user_1',
    selected: true,
    createdAt: DateTime(2020, 1, 16),
  ),
  PhotoModel(
    id: 'photo_3',
    path: 'assets/images/05.png',
    userId: 'user_1',
    selected: true,
    createdAt: DateTime(2020, 1, 17),
  ),
  PhotoModel(
    id: 'photo_4',
    path: 'assets/images/06.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 18),
  ),
  PhotoModel(
    id: 'photo_5',
    path: 'assets/images/07.png',
    userId: 'user_1',
    selected: true,
    createdAt: DateTime(2020, 1, 19),
  ),
  PhotoModel(
    id: 'photo_6',
    path: 'assets/images/08.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 20),
  ),
  PhotoModel(
    id: 'photo_7',
    path: 'assets/images/09.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 21),
  ),
  PhotoModel(
    id: 'photo_8',
    path: 'assets/images/010.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 22),
  ),
];

// Mock add photos list
List<PhotoModel> mockAddPhotosList = [
  PhotoModel(
    id: 'add_1',
    path: 'assets/images/03.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 15),
  ),
  PhotoModel(
    id: 'add_2',
    path: 'assets/images/04.png',
    userId: 'user_1',
    selected: true,
    createdAt: DateTime(2020, 1, 16),
  ),
  PhotoModel(
    id: 'add_3',
    path: 'assets/images/07.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 17),
  ),
  PhotoModel(
    id: 'add_4',
    path: 'assets/images/010.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 18),
  ),
  PhotoModel(
    id: 'add_5',
    path: 'assets/images/05.png',
    userId: 'user_1',
    selected: true,
    createdAt: DateTime(2020, 1, 19),
  ),
  PhotoModel(
    id: 'add_6',
    path: 'assets/images/07.png',
    userId: 'user_1',
    selected: true,
    createdAt: DateTime(2020, 1, 20),
  ),
  PhotoModel(
    id: 'add_7',
    path: 'assets/images/08.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 21),
  ),
  PhotoModel(
    id: 'add_8',
    path: 'assets/images/04.png',
    userId: 'user_1',
    selected: false,
    createdAt: DateTime(2020, 1, 22),
  ),
];
