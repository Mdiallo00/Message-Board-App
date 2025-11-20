// lib/models/app_user.dart
class AppUser {
  final String uid;
  final String firstName;
  final String lastName;
  final String role;
  final DateTime registrationDateTime;

  AppUser({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.registrationDateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'firstName': firstName,
      'lastName': lastName,
      'role': role,
      'registrationDateTime': registrationDateTime.toIso8601String(),
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'],
      firstName: map['firstName'],
      lastName: map['lastName'],
      role: map['role'],
      registrationDateTime: DateTime.parse(map['registrationDateTime']),
    );
  }
}
