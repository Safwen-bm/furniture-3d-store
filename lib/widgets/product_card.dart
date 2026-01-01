import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/favorites_service.dart';

class ProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback? onTap;
  final bool showLikeButton;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.showLikeButton = true,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late Future<bool> _isFavoriteFuture;
  final FavoritesService _favoritesService = FavoritesService();

  @override
  void initState() {
    super.initState();
    _loadFavorite();
  }

  @override
  void didUpdateWidget(covariant ProductCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // If the product changed (different ID), reload the favorite status
    if (widget.product.id != oldWidget.product.id) {
      _loadFavorite();
    }
  }

  void _loadFavorite() {
    _isFavoriteFuture = _favoritesService.isFavorite(widget.product.id);
  }

  Future<void> _toggleFavorite() async {
    await _favoritesService.toggleFavorite(widget.product);
    if (!mounted) return;

    setState(() {
      _isFavoriteFuture = _favoritesService.isFavorite(widget.product.id);
    });

    final isFav = await _isFavoriteFuture;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isFav ? 'Added to favorites' : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: widget.onTap,
        child: Card(
          elevation: 2.5,
          shadowColor: Colors.black.withOpacity(0.15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🖼 Image
              Expanded(
                flex: 3,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      widget.product.image2D,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: theme.colorScheme.surfaceVariant,
                        child: const Icon(Icons.image_not_supported, size: 48),
                      ),
                    ),

                    // subtle gradient
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.05),
                              Colors.black.withOpacity(0.25),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // ❤️ Favorite
                    if (widget.showLikeButton)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: FutureBuilder<bool>(
                          future: _isFavoriteFuture,
                          builder: (context, snapshot) {
                            final isFav = snapshot.data ?? false;
                            return Material(
                              color: theme.colorScheme.surface.withOpacity(0.9),
                              shape: const CircleBorder(),
                              child: IconButton(
                                iconSize: 20,
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFav
                                      ? Colors.red
                                      : theme.colorScheme.onSurface,
                                ),
                                onPressed: _toggleFavorite,
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),

              // 📄 Content
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 4),

                    Text(
                      '\$${widget.product.price.toStringAsFixed(2)}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),

                    Text(
                      widget.product.category,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
