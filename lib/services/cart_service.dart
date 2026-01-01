import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? _userId = FirebaseAuth.instance.currentUser?.uid;

  // Get user's cart collection reference
  CollectionReference<Map<String, dynamic>> get _cartRef =>
      _firestore.collection('users').doc(_userId).collection('cart');

  // Add or update item in cart
  Future<void> addToCart(Product product) async {
    if (_userId == null) return;

    final docRef = _cartRef.doc(product.id);

    await docRef.get().then((doc) async {
      if (doc.exists) {
        // Update quantity
        await docRef.update({
          'quantity': FieldValue.increment(1),
        });
      } else {
        // Add new item
        await docRef.set({
          'productId': product.id,
          'name': product.name,
          'price': product.price,
          'image2D': product.image2D,
          'quantity': 1,
          'addedAt': FieldValue.serverTimestamp(),
        });
      }
    });
  }

  // Decrease quantity or remove if 0
  Future<void> decreaseQuantity(String productId) async {
    if (_userId == null) return;

    final docRef = _cartRef.doc(productId);
    final doc = await docRef.get();

    if (doc.exists) {
      final quantity = doc['quantity'] as int;
      if (quantity <= 1) {
        await docRef.delete();
      } else {
        await docRef.update({'quantity': FieldValue.increment(-1)});
      }
    }
  }

  // Remove item completely
  Future<void> removeFromCart(String productId) async {
    if (_userId == null) return;
    await _cartRef.doc(productId).delete();
  }

  // Stream cart items (real-time)
  Stream<List<Map<String, dynamic>>> get cartItems {
    if (_userId == null) return Stream.value([]);
    return _cartRef.snapshots().map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  // Calculate total price (client-side)
  double calculateTotal(List<Map<String, dynamic>> items) {
    return items.fold(0.0, (sum, item) => sum + (item['price'] as double) * (item['quantity'] as int));
  }
    // Public method to increment quantity
  Future<void> incrementQuantity(String productId) async {
    if (_userId == null) return;
    await _cartRef.doc(productId).update({
      'quantity': FieldValue.increment(1),
    });
  }
}