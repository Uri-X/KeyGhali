import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/place.dart';

class PlacesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'places';

  Stream<List<Place>> getPlaces() {
    return _firestore
        .collection(_collection)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Place.fromFirestore(d)).toList());
  }

  Stream<List<Place>> getUserPlaces(String uid) {
    return _firestore
        .collection(_collection)
        .where('createdBy', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Place.fromFirestore(d)).toList());
  }

  Future<void> addPlace(Place place) async {
    await _firestore.collection(_collection).add(place.toMap());
  }

  Future<void> updatePlace(Place place) async {
    await _firestore
        .collection(_collection)
        .doc(place.id)
        .update(place.toMap());
  }

  Future<void> deletePlace(String id) async {
    await _firestore.collection(_collection).doc(id).delete();
  }

  Future<Place?> getPlace(String id) async {
    final doc = await _firestore.collection(_collection).doc(id).get();
    if (doc.exists) return Place.fromFirestore(doc);
    return null;
  }
}