class UserModel {
  final String uid;
  final String firstName;
  final String lastName;
  final String email;
  final String contact;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.contact,
    required this.createdAt,
  });

  // Convert Firestore → Dart Object
  factory UserModel.fromMap(Map<String, dynamic> map, String docId) {
    return UserModel(
      uid: docId,
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      contact: map['contact'] ?? '',
      createdAt: map['createdAt'] != null
          ? map['createdAt'].toDate()
          : DateTime.now(),
    );
  }

  // Convert Dart Object → Firestore
  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'contact': contact,
      'createdAt': createdAt,
    };
  }
}
