import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/location_service.dart';

/// User location state provider
class LocationProvider extends ChangeNotifier {
  final LocationService _locationService = LocationService();

  Position? _currentPosition;
  bool _isLoading = false;
  String? _errorMessage;
  bool _permissionDenied = false;
  bool _serviceDisabled = false;
  bool _locationSkipped = false;

  // Getters
  Position? get currentPosition => _currentPosition;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasLocation => _currentPosition != null || _locationSkipped;
  bool get permissionDenied => _permissionDenied;
  bool get serviceDisabled => _serviceDisabled;
  bool get locationSkipped => _locationSkipped;

  /// Get current location
  Future<void> getCurrentLocation() async {
    _setLoading(true);
    _clearError();
    _permissionDenied = false;
    _serviceDisabled = false;

    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _serviceDisabled = true;
        _setError('Location services are disabled');
        _setLoading(false);
        return;
      }

      // Check permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _permissionDenied = true;
          _setError('Location permission denied');
          _setLoading(false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _permissionDenied = true;
        _setError('Location permission permanently denied');
        _setLoading(false);
        return;
      }

      // Get position
      _currentPosition = await _locationService.getCurrentLocation();
      if (_currentPosition == null) {
        _setError('Could not get location');
      }
      _setLoading(false);
    } catch (e) {
      _setError('Failed to get location');
      _setLoading(false);
    }
  }

  /// Open app settings
  Future<void> openSettings() async {
    await _locationService.openLocationSettings();
  }

  /// Open location services settings
  Future<void> openLocationServices() async {
    await _locationService.openLocationServiceSettings();
  }

  /// Skip location and continue with default
  void continueWithoutLocation() {
    _locationSkipped = true;
    _clearError();
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }
}
