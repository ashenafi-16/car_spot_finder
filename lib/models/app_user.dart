import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String uid;
  final String name;
  final String email;
  final String? phone;
  final String? location;
  final String? photoUrl;
  final DateTime memberSince;
  final List<String> favoriteParkingIds;

  AppUser({
    required this.uid,
    required this.name,
    required this.email,
    this.phone,
    this.location,
    this.photoUrl,
    required this.memberSince,
    this.favoriteParkingIds = const [],
  });

  factory AppUser.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppUser(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'],
      location: data['location'],
      photoUrl: data['photoUrl'],
      memberSince:
          (data['memberSince'] as Timestamp?)?.toDate() ?? DateTime.now(),
      favoriteParkingIds: List<String>.from(data['favoriteParkingIds'] ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'location': location,
      'photoUrl': photoUrl,
      'memberSince': Timestamp.fromDate(memberSince),
      'favoriteParkingIds': favoriteParkingIds,
    };
  }

  AppUser copyWith({
    String? name,
    String? email,
    String? phone,
    String? location,
    String? photoUrl,
    List<String>? favoriteParkingIds,
  }) {
    return AppUser(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      photoUrl: photoUrl ?? this.photoUrl,
      memberSince: memberSince,
      favoriteParkingIds: favoriteParkingIds ?? this.favoriteParkingIds,
    );
  }

  bool isFavorite(String parkingId) {
    return favoriteParkingIds.contains(parkingId);
  }

  String get memberSinceYear {
    return 'Member since ${memberSince.year}';
  }
}
