class UserModel {
  final String id;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final List<String> skills;
  final String? photoUrl;

  UserModel({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.skills = const [],
    this.photoUrl,
  });

  String get fullName => '$firstName $lastName';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'skills': skills,
      'photoUrl': photoUrl,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      username: map['username'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      skills: List<String>.from(map['skills'] ?? []),
      photoUrl: map['photoUrl'],
    );
  }
}
