import 'package:flutter/material.dart';
import '../models/parking.dart';
import '../services/firestore_service.dart';

class ParkingProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<Parking> _parkings = [];
  List<Parking> _filteredParkings = [];
  List<String> _favoriteIds = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';

  List<Parking> get parkings => _parkings;
  List<Parking> get filteredParkings => _filteredParkings;
  List<String> get favoriteIds => _favoriteIds;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  Future<void> loadParkings() async {
    _setLoading(true);
    _clearError();

    try {
      _parkings = await _firestoreService.getParkings();
      _filteredParkings = List.from(_parkings);
      _setLoading(false);
    } catch (e) {
      _setError('Failed to load parking spots');
      _setLoading(false);
    }
  }

  void updateParkings(List<Parking> parkings) {
    _parkings = parkings;
    _applySearch();
    notifyListeners();
  }

  void searchParkings(String query) {
    _searchQuery = query;
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    final cleanQuery = _searchQuery.trim().toLowerCase();
    
    if (cleanQuery.isEmpty) {
      _filteredParkings = List.from(_parkings);
    } else {
      _filteredParkings = _parkings.where((parking) {
        return parking.name.toLowerCase().contains(cleanQuery) ||
            parking.services.any((s) => s.toLowerCase().contains(cleanQuery));
      }).toList();
    }
  }

  void clearSearch() {
    _searchQuery = '';
    _filteredParkings = List.from(_parkings);
    notifyListeners();
  }

  void setFavoriteIds(List<String> ids) {
    _favoriteIds = ids;
    notifyListeners();
  }

  bool isFavorite(String parkingId) {
    return _favoriteIds.contains(parkingId);
  }

  Future<void> toggleFavorite(String uid, String parkingId) async {
    try {
      if (_favoriteIds.contains(parkingId)) {
        await _firestoreService.removeFromFavorites(uid, parkingId);
        _favoriteIds.remove(parkingId);
      } else {
        await _firestoreService.addToFavorites(uid, parkingId);
        _favoriteIds.add(parkingId);
      }
      notifyListeners();
    } catch (e) {
      _setError('Failed to update favorites');
    }
  }

  List<Parking> get favoriteParkings {
    return _parkings.where((p) => _favoriteIds.contains(p.id)).toList();
  }

  List<Parking> get nearbyParkings {
    final sorted = List<Parking>.from(_parkings);
    sorted.sort((a, b) {
      final distA = a.distanceKm ?? double.infinity;
      final distB = b.distanceKm ?? double.infinity;
      return distA.compareTo(distB);
    });
    return sorted;
  }

  Future<void> seedData() async {
    try {
      await _firestoreService.seedParkings();
      await loadParkings();
    } catch (e) {
      _setError('Failed to seed data');
    }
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
