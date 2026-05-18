class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String avatar;
  final String coverImage;
  final String bio;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.avatar,
    this.coverImage = '',
    this.bio = '',
    required this.createdAt,
  });

  String get fullName => '$firstName $lastName';

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      avatar: json['avatar'] ?? 'assets/images/02.png',
      coverImage: json['coverImage'] ?? '',
      bio: json['bio'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'avatar': avatar,
      'coverImage': coverImage,
      'bio': bio,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? avatar,
    String? coverImage,
    String? bio,
  }) {
    return UserModel(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      coverImage: coverImage ?? this.coverImage,
      bio: bio ?? this.bio,
      createdAt: createdAt,
    );
  }
}

// Mock current user
UserModel currentUser = UserModel(
  id: 'user_1',
  firstName: 'Yoo',
  lastName: 'Jin',
  email: 'yoojin@gmail.com',
  avatar: 'assets/images/02.png',
  coverImage: 'assets/images/01.png',
  bio: 'Traveler',
  createdAt: DateTime(2020, 1, 1),
);
