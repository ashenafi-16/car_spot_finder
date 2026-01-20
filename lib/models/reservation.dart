import 'package:cloud_firestore/cloud_firestore.dart';

class Reservation {
  final String id;
  final String parkingId;
  final String userId;
  final String parkingName;
  final String parkingLocation;
  final String parkingImage;
  final double pricePerHour;
  final DateTime startTime;
  final DateTime endTime;
  final String status;
  final DateTime createdAt;
  final double? rating;

  Reservation({
    required this.id,
    required this.parkingId,
    required this.userId,
    required this.parkingName,
    required this.parkingLocation,
    required this.parkingImage,
    required this.pricePerHour,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.createdAt,
    this.rating,
  });

  factory Reservation.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Reservation(
      id: doc.id,
      parkingId: data['parkingId'] ?? '',
      userId: data['userId'] ?? '',
      parkingName: data['parkingName'] ?? 'Unknown Parking',
      parkingLocation: data['parkingLocation'] ?? 'Unknown Location',
      parkingImage: data['parkingImage'] ?? '',
      pricePerHour: (data['pricePerHour'] ?? 0).toDouble(),
      startTime: (data['startTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endTime: (data['endTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: data['status'] ?? 'completed',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      rating: data['rating']?.toDouble(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'parkingId': parkingId,
      'userId': userId,
      'parkingName': parkingName,
      'parkingLocation': parkingLocation,
      'parkingImage': parkingImage,
      'pricePerHour': pricePerHour,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': Timestamp.fromDate(endTime),
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'rating': rating,
    };
  }

  String get formattedPrice => '${pricePerHour.toInt()} Birr/hr';

  double get totalHours {
    return endTime.difference(startTime).inMinutes / 60;
  }

  double get totalCost => totalHours * pricePerHour;
}
