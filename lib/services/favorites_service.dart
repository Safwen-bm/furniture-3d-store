import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product.dart';

class FavoritesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? _userId = FirebaseAuth.instance.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _favoritesRef =>
      _firestore.collection('users').doc(_userId).collection('favorites');

  // Toggle favorite
  Future<void> toggleFavorite(Product product) async {
    if (_userId == null) return;

    final docRef = _favoritesRef.doc(product.id);

    final doc = await docRef.get();
    if (doc.exists) {
      await docRef.delete();
    } else {
      await docRef.set({
        'productId': product.id,
        'name': product.name,
        'image2D': product.image2D,
        'category': product.category,
        'price': product.price,
        'addedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // Check if favorite
  Future<bool> isFavorite(String productId) async {
    if (_userId == null) return false;
    final doc = await _favoritesRef.doc(productId).get();
    return doc.exists;
  }

  // Stream favorites (real-time list)
  Stream<List<Map<String, dynamic>>> get favoritesStream {
    if (_userId == null) return Stream.value([]);
    return _favoritesRef.snapshots().map((snap) => snap.docs.map((doc) => doc.data()).toList());
  }
}