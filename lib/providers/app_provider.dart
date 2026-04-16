import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/location_model.dart';

class AppProvider extends ChangeNotifier {
  List<Location> _allLocations = [];
  List<Location> _filteredLocations = [];
  Location? _selectedLocation;
  String _selectedCategory = 'all';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<Location> get allLocations => _allLocations;
  List<Location> get filteredLocations => _filteredLocations;
  Location? get selectedLocation => _selectedLocation;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Set locations from API
  void setLocations(List<Location> locations) {
    _allLocations = locations;
    _applyFilters();
    notifyListeners();
  }

  // Select location
  void selectLocation(Location location) {
    _selectedLocation = location;
    notifyListeners();
  }

  // Deselect location
  void deselectLocation() {
    _selectedLocation = null;
    notifyListeners();
  }

  // Update category filter
  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  // Update search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  // Apply category and search filters
  void _applyFilters() {
    _filteredLocations = _allLocations.where((location) {
      final matchesCategory =
          _selectedCategory == 'all' ||
          location.category.toString().split('.').last == _selectedCategory;
      final matchesSearch =
          location.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          location.description.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  // Set loading state
  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Set error message
  void setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
