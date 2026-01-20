import 'package:geolocator/geolocator.dart';
import '../models/parking.dart';

/// Location service for GPS and distance calculations
class LocationService {
  /// Get current user location
  Future<Position?> getCurrentLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return null;
      }

      // Check and request permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return null;
      }

      // Get current position
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
    } catch (e) {
      return null;
    }
  }

  /// Calculate distance between two coordinates in kilometers
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2) / 1000;
  }

  /// Sort parkings by distance from user location
  List<Parking> sortParkingsByDistance(
    List<Parking> parkings,
    Position userLocation,
  ) {
    final parkingsWithDistance = parkings.map((parking) {
      final distance = calculateDistance(
        userLocation.latitude,
        userLocation.longitude,
        parking.latitude,
        parking.longitude,
      );
      return parking.copyWithDistance(distance);
    }).toList();

    parkingsWithDistance.sort((a, b) {
      return (a.distanceKm ?? double.infinity).compareTo(
        b.distanceKm ?? double.infinity,
      );
    });

    return parkingsWithDistance;
  }

  /// Update parkings with distance from user location
  List<Parking> updateParkingsWithDistance(
    List<Parking> parkings,
    Position userLocation,
  ) {
    return parkings.map((parking) {
      final distance = calculateDistance(
        userLocation.latitude,
        userLocation.longitude,
        parking.latitude,
        parking.longitude,
      );
      return parking.copyWithDistance(distance);
    }).toList();
  }

  /// Get permission status
  Future<LocationPermission> getPermissionStatus() async {
    return await Geolocator.checkPermission();
  }

  /// Open app settings for location permission
  Future<bool> openLocationSettings() async {
    return await Geolocator.openAppSettings();
  }

  /// Open location settings
  Future<bool> openLocationServiceSettings() async {
    return await Geolocator.openLocationSettings();
  }
}
