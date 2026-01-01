import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:badges/badges.dart' as badges;

import 'home_screen.dart';
import 'products_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

import '../services/cart_service.dart';
import './chatbot_screen.dart';

class MainShell extends StatefulWidget {
  final void Function(bool) onThemeToggle; // Callback from MyApp

  const MainShell({
    super.key,
    required this.onThemeToggle,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomeScreen(),
      const ProductsScreen(),
      const CartScreen(),
      ProfileScreen(onThemeToggle: widget.onThemeToggle), // ← Pass callback here
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        backgroundColor: Colors.transparent,
        color: Theme.of(context).colorScheme.primary,
        buttonBackgroundColor: Theme.of(context).colorScheme.primary,
        animationDuration: const Duration(milliseconds: 300),
        height: 65,
        items: [
          CurvedNavigationBarItem(
            child: const Icon(Icons.home, color: Colors.white),
            label: 'Home',
          ),
          CurvedNavigationBarItem(
            child: const Icon(Icons.chair, color: Colors.white),
            label: 'Products',
          ),
          CurvedNavigationBarItem(
            child: badges.Badge(
              badgeContent: StreamBuilder<List<Map<String, dynamic>>>(
                stream: CartService().cartItems,
                builder: (context, snapshot) {
                  final count = snapshot.data?.length ?? 0;
                  return count > 0
                      ? Text(
                          '$count',
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        )
                      : const SizedBox.shrink();
                },
              ),
              position: badges.BadgePosition.topEnd(top: -8, end: -8),
              child: const Icon(Icons.shopping_cart, color: Colors.white),
            ),
            label: 'Cart',
          ),
          CurvedNavigationBarItem(
            child: const Icon(Icons.person, color: Colors.white),
            label: 'Profile',
          ),
        ],
        onTap: (index) => setState(() => _currentIndex = index),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            ),
            builder: (context) => DraggableScrollableSheet(
              initialChildSize: 0.9,
              minChildSize: 0.5,
              maxChildSize: 0.95,
              expand: false,
              builder: (_, scrollController) => const ChatbotContent(),
            ),
          );
        },
        child: const Icon(Icons.chat, color: Colors.white),
      ),
    );
  }
}