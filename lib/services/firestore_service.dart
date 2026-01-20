import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/parking.dart';
import '../models/app_user.dart';
import '../models/reservation.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _usersCollection => _firestore.collection('users');
  CollectionReference get _parkingsCollection =>
      _firestore.collection('parkings');
  CollectionReference get _reservationsCollection =>
      _firestore.collection('reservations');

  Future<List<Parking>> getParkings() async {
    try {
      final snapshot = await _parkingsCollection.get();
      return snapshot.docs.map((doc) => Parking.fromFirestore(doc)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<Parking?> getParkingById(String parkingId) async {
    try {
      final doc = await _parkingsCollection.doc(parkingId).get();
      if (doc.exists) {
        return Parking.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<Parking>> parkingsStream() {
    return _parkingsCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Parking.fromFirestore(doc)).toList();
    });
  }

  Future<List<Parking>> searchParkings(String query) async {
    try {
      final snapshot = await _parkingsCollection.get();
      final parkings = snapshot.docs
          .map((doc) => Parking.fromFirestore(doc))
          .toList();

      if (query.isEmpty) return parkings;

      final lowerQuery = query.toLowerCase();
      return parkings.where((parking) {
        return parking.name.toLowerCase().contains(lowerQuery) ||
            parking.services.any((s) => s.toLowerCase().contains(lowerQuery));
      }).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<AppUser?> getUserProfile(String uid) async {
    try {
      final doc = await _usersCollection.doc(uid).get();
      if (doc.exists) {
        return AppUser.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Stream<AppUser?> userProfileStream(String uid) {
    return _usersCollection.doc(uid).snapshots().map((doc) {
      if (doc.exists) {
        return AppUser.fromFirestore(doc);
      }
      return null;
    });
  }

  Future<void> updateUserProfile({
    required String uid,
    String? name,
    String? phone,
    String? location,
    String? photoUrl,
  }) async {
    try {
      final updates = <String, dynamic>{};
      if (name != null) updates['name'] = name;
      if (phone != null) updates['phone'] = phone;
      if (location != null) updates['location'] = location;
      if (photoUrl != null) updates['photoUrl'] = photoUrl;

      if (updates.isNotEmpty) {
        await _usersCollection.doc(uid).update(updates);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addToFavorites(String uid, String parkingId) async {
    try {
      await _usersCollection.doc(uid).update({
        'favoriteParkingIds': FieldValue.arrayUnion([parkingId]),
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeFromFavorites(String uid, String parkingId) async {
    try {
      await _usersCollection.doc(uid).update({
        'favoriteParkingIds': FieldValue.arrayRemove([parkingId]),
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Parking>> getFavoriteParkings(String uid) async {
    try {
      final userDoc = await _usersCollection.doc(uid).get();
      if (!userDoc.exists) return [];

      final user = AppUser.fromFirestore(userDoc);
      if (user.favoriteParkingIds.isEmpty) return [];

      final List<Parking> favorites = [];
      for (final parkingId in user.favoriteParkingIds) {
        final parking = await getParkingById(parkingId);
        if (parking != null) {
          favorites.add(parking);
        }
      }
      return favorites;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Reservation>> getUserReservations(String uid) async {
    try {
      final snapshot = await _reservationsCollection
          .where('userId', isEqualTo: uid)
          .get();
      
      final reservations = snapshot.docs
          .map((doc) => Reservation.fromFirestore(doc))
          .toList();
      
      reservations.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
      return reservations;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Reservation>> getReservationsByStatus(
    String uid,
    String status,
  ) async {
    try {
      final snapshot = await _reservationsCollection
          .where('userId', isEqualTo: uid)
          .where('status', isEqualTo: status)
          .get();
          
      final reservations = snapshot.docs
          .map((doc) => Reservation.fromFirestore(doc))
          .toList();
          
      reservations.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
      return reservations;
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<Reservation>> reservationsStream(String uid) {
    return _reservationsCollection
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snapshot) {
          final reservations = snapshot.docs
              .map((doc) => Reservation.fromFirestore(doc))
              .toList();
          
          reservations.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          
          return reservations;
        });
  }

  Future<String> createReservation({
    required String userId,
    required String parkingId,
    required String parkingName,
    required String parkingLocation,
    required String parkingImage,
    required double pricePerHour,
    required int durationHours,
  }) async {
    try {
      final now = DateTime.now();
      final endTime = now.add(Duration(hours: durationHours));

      final docRef = await _reservationsCollection.add({
        'userId': userId,
        'parkingId': parkingId,
        'parkingName': parkingName,
        'parkingLocation': parkingLocation,
        'parkingImage': parkingImage,
        'pricePerHour': pricePerHour,
        'startTime': Timestamp.fromDate(now),
        'endTime': Timestamp.fromDate(endTime),
        'status': 'active',
        'createdAt': Timestamp.fromDate(now),
      });
      return docRef.id;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateReservationStatus(
    String reservationId,
    String status,
  ) async {
    try {
      await _reservationsCollection.doc(reservationId).update({
        'status': status,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> seedParkings() async {
    final sampleParkingSpots = [
      {
        'name': 'AASTU Main Gate Parking',
        'imageUrl': 'assets/images/empty-parking-lot-parking-lane-outdoor-public-park.jpg',
        'rating': 4.5,
        'ratingCount': 28,
        'latitude': 8.8872,
        'longitude': 38.8106,
        'services': ['Covered', 'Security Guard', '24/7 Access'],
        'phone': '+251 91 098 765',
        'address': 'Main Gate, AASTU, Addis Ababa',
        'hourlyRate': 15.0,
        'dailyRate': 100.0,
        'totalSpots': 100,
        'availableSpots': 45,
        'openTime': '06:00',
        'closeTime': '22:00',
        'is24Hours': false,
        'isCovered': true,
        'hasEVCharging': false,
        'hasDisabledAccess': true,
        'hasValet': false,
        'hasCCTV': true,
      },
      {
        'name': 'Tuludimtu Square Parking',
        'imageUrl': 'assets/images/pexels-kelly-2833714.jpg',
        'rating': 4.2,
        'ratingCount': 15,
        'latitude': 8.8852,
        'longitude': 38.8126,
        'services': ['Open Air', 'CCTV', 'Cheap Rates'],
        'phone': '+251 91 345 6789',
        'address': 'Tuludimtu Square, Akaki Kality, Addis Ababa',
        'hourlyRate': 10.0,
        'dailyRate': 60.0,
        'totalSpots': 50,
        'availableSpots': 32,
        'openTime': '05:00',
        'closeTime': '23:00',
        'is24Hours': false,
        'isCovered': false,
        'hasEVCharging': false,
        'hasDisabledAccess': true,
        'hasValet': false,
        'hasCCTV': true,
      },
      {
        'name': 'Kilinto Premium Parking',
        'imageUrl': 'assets/images/pexels-introspectivedsgn-4062391.jpg',
        'rating': 4.8,
        'ratingCount': 42,
        'latitude': 8.8792,
        'longitude': 38.8046,
        'services': ['Valet', 'Car Wash', 'EV Charging', 'VIP'],
        'phone': '+251 91 456 7890',
        'address': 'Akaki Kality Terminal, Kilinto, Addis Ababa',
        'hourlyRate': 25.0,
        'dailyRate': 180.0,
        'totalSpots': 200,
        'availableSpots': 8,
        'openTime': '00:00',
        'closeTime': '23:59',
        'is24Hours': true,
        'isCovered': true,
        'hasEVCharging': true,
        'hasDisabledAccess': true,
        'hasValet': true,
        'hasCCTV': true,
      },
      {
        'name': 'Industrial Zone Secure Parking',
        'imageUrl': 'assets/images/pexels-introspectivedsgn-7980888.jpg',
        'rating': 3.9,
        'ratingCount': 8,
        'latitude': 8.8912,
        'longitude': 38.8166,
        'services': ['Large Trucks', 'Overnight', 'Fenced', 'Security'],
        'phone': '+251 91 567 8901',
        'address': 'Kaliti Industrial Area, Addis Ababa',
        'hourlyRate': 20.0,
        'dailyRate': 120.0,
        'totalSpots': 80,
        'availableSpots': 0,
        'openTime': '00:00',
        'closeTime': '23:59',
        'is24Hours': true,
        'isCovered': false,
        'hasEVCharging': false,
        'hasDisabledAccess': false,
        'hasValet': false,
        'hasCCTV': true,
      },
      {
        'name': 'Mekanissa Central Parking',
        'imageUrl': 'assets/images/empty-parking-lot-parking-lane-outdoor-public-park (2).jpg',
        'rating': 4.0,
        'ratingCount': 12,
        'latitude': 8.8832,
        'longitude': 38.7986,
        'services': ['Quick Stop', 'Free First Hour', 'Paved', 'Well-Lit'],
        'phone': '+251 91 678 9012',
        'address': 'Mekanissa Road, Nifas Silk Lafto, Addis Ababa',
        'hourlyRate': 5.0,
        'dailyRate': 30.0,
        'totalSpots': 30,
        'availableSpots': 18,
        'openTime': '06:00',
        'closeTime': '20:00',
        'is24Hours': false,
        'isCovered': false,
        'hasEVCharging': false,
        'hasDisabledAccess': true,
        'hasValet': false,
        'hasCCTV': false,
      },
    ];

    for (final spot in sampleParkingSpots) {
      await _parkingsCollection.add(spot);
    }
  }
}
