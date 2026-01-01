import 'package:flutter/material.dart';
import '../services/favorites_service.dart';
import '../widgets/product_card.dart';
import '../screens/product_details.dart';
import '../models/product.dart';

class ProfileFavoritesPreview extends StatelessWidget {
  const ProfileFavoritesPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Favorites',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        StreamBuilder<List<Map<String, dynamic>>>(
          stream: FavoritesService().favoritesStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final favs = snapshot.data ?? [];
            if (favs.isEmpty) {
              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 80,
                          color: theme.colorScheme.primary.withOpacity(0.4),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'No favorites yet',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Start saving your dream pieces!',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            return SizedBox(
              height: 300, // Enough for card + some padding
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: favs.length,
                itemBuilder: (context, index) {
                  final fav = favs[index];

                  // Convert Map to Product (so ProductCard can use it)
                  final product = Product(
                    id: fav['productId'],
                    name: fav['name'],
                    image2D: fav['image2D'],
                    category: fav['category'],
                    price: fav['price'],
                    model3DPath: '', // If not saved, empty or handle later
                    description: '', // Same
                    isPopular: false,
                  );

                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: SizedBox(
                      width: 220, // Slightly wider for better look
                      child: ProductCard(
                        product: product,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetailsScreen(product: product),
                            ),
                          );
                        },
                        showLikeButton: true, // Keep heart toggle
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}