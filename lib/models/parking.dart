import 'package:cloud_firestore/cloud_firestore.dart';

enum ParkingStatus { available, limited, full }

class Parking {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final int ratingCount;
  final double latitude;
  final double longitude;
  final List<String> services;
  final String phone;
  final String address;

  final double hourlyRate;
  final double dailyRate;
  final int totalSpots;
  final int availableSpots;
  final String openTime;
  final String closeTime;
  final bool is24Hours;
  final bool isCovered;
  final bool hasEVCharging;
  final bool hasDisabledAccess;
  final bool hasValet;
  final bool hasCCTV;

  double? distanceKm;

  Parking({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    this.ratingCount = 0,
    required this.latitude,
    required this.longitude,
    required this.services,
    required this.phone,
    required this.address,
    this.distanceKm,
    this.hourlyRate = 20.0,
    this.dailyRate = 150.0,
    this.totalSpots = 50,
    this.availableSpots = 25,
    this.openTime = '06:00',
    this.closeTime = '22:00',
    this.is24Hours = false,
    this.isCovered = false,
    this.hasEVCharging = false,
    this.hasDisabledAccess = true,
    this.hasValet = false,
    this.hasCCTV = true,
  });

  factory Parking.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Parking(
      id: doc.id,
      name: data['name'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      rating: _parseDouble(data['rating']),
      ratingCount: (data['ratingCount'] as num?)?.toInt() ?? 0,
      latitude: _parseDouble(data['latitude']),
      longitude: _parseDouble(data['longitude']),
      services: List<String>.from(data['services'] ?? []),
      phone: data['phone'] ?? '',
      address: data['address'] ?? '',
      hourlyRate: _parseDouble(data['hourlyRate'], defaultValue: 20.0),
      dailyRate: _parseDouble(data['dailyRate'], defaultValue: 150.0),
      totalSpots: (data['totalSpots'] as num?)?.toInt() ?? 50,
      availableSpots: (data['availableSpots'] as num?)?.toInt() ?? 25,
      openTime: data['openTime'] ?? '06:00',
      closeTime: data['closeTime'] ?? '22:00',
      is24Hours: data['is24Hours'] ?? false,
      isCovered: data['isCovered'] ?? false,
      hasEVCharging: data['hasEVCharging'] ?? false,
      hasDisabledAccess: data['hasDisabledAccess'] ?? true,
      hasValet: data['hasValet'] ?? false,
      hasCCTV: data['hasCCTV'] ?? true,
    );
  }

  static double _parseDouble(dynamic value, {double defaultValue = 0.0}) {
    if (value == null) return defaultValue;
    if (value is num) return value.toDouble();
    if (value is String) {
      return double.tryParse(value.trim()) ?? defaultValue;
    }
    return defaultValue;
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'ratingCount': ratingCount,
      'latitude': latitude,
      'longitude': longitude,
      'services': services,
      'phone': phone,
      'address': address,
      'hourlyRate': hourlyRate,
      'dailyRate': dailyRate,
      'totalSpots': totalSpots,
      'availableSpots': availableSpots,
      'openTime': openTime,
      'closeTime': closeTime,
      'is24Hours': is24Hours,
      'isCovered': isCovered,
      'hasEVCharging': hasEVCharging,
      'hasDisabledAccess': hasDisabledAccess,
      'hasValet': hasValet,
      'hasCCTV': hasCCTV,
    };
  }

  Parking copyWithDistance(double distance) {
    return Parking(
      id: id,
      name: name,
      imageUrl: imageUrl,
      rating: rating,
      ratingCount: ratingCount,
      latitude: latitude,
      longitude: longitude,
      services: services,
      phone: phone,
      address: address,
      distanceKm: distance,
      hourlyRate: hourlyRate,
      dailyRate: dailyRate,
      totalSpots: totalSpots,
      availableSpots: availableSpots,
      openTime: openTime,
      closeTime: closeTime,
      is24Hours: is24Hours,
      isCovered: isCovered,
      hasEVCharging: hasEVCharging,
      hasDisabledAccess: hasDisabledAccess,
      hasValet: hasValet,
      hasCCTV: hasCCTV,
    );
  }

  Parking copyWithRating(double newRating, int newRatingCount) {
    return Parking(
      id: id,
      name: name,
      imageUrl: imageUrl,
      rating: newRating,
      ratingCount: newRatingCount,
      latitude: latitude,
      longitude: longitude,
      services: services,
      phone: phone,
      address: address,
      distanceKm: distanceKm,
      hourlyRate: hourlyRate,
      dailyRate: dailyRate,
      totalSpots: totalSpots,
      availableSpots: availableSpots,
      openTime: openTime,
      closeTime: closeTime,
      is24Hours: is24Hours,
      isCovered: isCovered,
      hasEVCharging: hasEVCharging,
      hasDisabledAccess: hasDisabledAccess,
      hasValet: hasValet,
      hasCCTV: hasCCTV,
    );
  }

  ParkingStatus get status {
    if (availableSpots == 0) return ParkingStatus.full;
    if (availableSpots <= totalSpots * 0.2) return ParkingStatus.limited;
    return ParkingStatus.available;
  }

  String get statusText {
    switch (status) {
      case ParkingStatus.available:
        return 'Available';
      case ParkingStatus.limited:
        return 'Limited';
      case ParkingStatus.full:
        return 'Full';
    }
  }

  String get formattedDistance {
    if (distanceKm == null) return '';
    return '${distanceKm!.toStringAsFixed(1)} km';
  }

  String get servicesText {
    return services.join(', ');
  }

  String get formattedRatingWithCount {
    if (ratingCount == 0) return 'No ratings';
    return '${rating.toStringAsFixed(1)} ($ratingCount)';
  }

  String get formattedHourlyRate {
    return '${hourlyRate.toStringAsFixed(0)} Birr/hr';
  }

  String get formattedDailyRate {
    return '${dailyRate.toStringAsFixed(0)} Birr/day';
  }

  String get operatingHours {
    if (is24Hours) return 'Open 24 Hours';
    return '$openTime - $closeTime';
  }

  String get spotsText {
    return '$availableSpots / $totalSpots spots';
  }

  bool get isOpenNow {
    if (is24Hours) return true;
    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    return currentTime.compareTo(openTime) >= 0 &&
        currentTime.compareTo(closeTime) <= 0;
  }
}
