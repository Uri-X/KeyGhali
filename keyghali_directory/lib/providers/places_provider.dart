import 'dart:async';
import 'package:flutter/material.dart';
import '../models/place.dart';
import '../services/places_service.dart';

enum PlacesStatus { initial, loading, loaded, error }

class PlacesProvider extends ChangeNotifier {
  final PlacesService _placesService = PlacesService();

  PlacesStatus _status = PlacesStatus.initial;
  List<Place> _allPlaces = [];
  List<Place> _userPlaces = [];
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  StreamSubscription? _placesSubscription;
  StreamSubscription? _userPlacesSubscription;

  PlacesStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<Place> get filteredPlaces {
    return _allPlaces.where((p) {
      final matchesSearch =
          p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.address.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == 'All' || p.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<Place> get userPlaces => _userPlaces;

  List<String> get categories => [
        'All',
        'Hospital',
        'Police Station',
        'Library',
        'Restaurant',
        'Café',
        'Park',
        'Tourist Attraction',
        'Utility Office',
        'Other',
      ];

  void init(String uid) {
    _status = PlacesStatus.loading;
    notifyListeners();

    _placesSubscription = _placesService.getPlaces().listen(
      (places) {
        _allPlaces = places;
        _status = PlacesStatus.loaded;
        notifyListeners();
      },
      onError: (e) {
        _errorMessage = e.toString();
        _status = PlacesStatus.error;
        notifyListeners();
      },
    );

    _userPlacesSubscription = _placesService.getUserPlaces(uid).listen(
      (places) {
        _userPlaces = places;
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    _placesSubscription?.cancel();
    _userPlacesSubscription?.cancel();
    super.dispose();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<bool> addPlace(Place place) async {
    try {
      await _placesService.addPlace(place);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updatePlace(Place place) async {
    try {
      await _placesService.updatePlace(place);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deletePlace(String id) async {
    try {
      await _placesService.deletePlace(id);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}