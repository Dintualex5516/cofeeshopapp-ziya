

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/coffee_shop_model.dart';
import '../controllers/coffee_shop_details_controller.dart';

class CoffeeDetailView extends StatelessWidget {
  final CoffeeShop coffeeShop;
  CoffeeDetailView({Key? key, required this.coffeeShop}) : super(key: key);

  final LinearGradient _backgroundGradient = LinearGradient(
    colors: [Colors.indigo, Colors.black],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CoffeeShopDetailsController(coffeeShop));

    return Scaffold(
      backgroundColor: Colors.transparent, 
      appBar: AppBar(
        title: Text(
          coffeeShop.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Obx(() {
            final fav = controller.isFavorite.value;
            return IconButton(
              icon: Icon(
                fav ? Icons.favorite : Icons.favorite_border,
                color: fav ? Colors.red : Colors.white,
              ),
              onPressed: controller.toggleFavorite,
            );
          }),
          IconButton(
            icon: const Icon(Icons.directions, color: Colors.blue),
            onPressed: controller.openNavigation,
          ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: _backgroundGradient,
        ),
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (coffeeShop.imageUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      coffeeShop.imageUrl!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                const SizedBox(height: 24),
                _glassContainer(
                  child: Text(
                    coffeeShop.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),
                _glassField(label: 'Address', value: coffeeShop.address ?? ""),
                const SizedBox(height: 16),
                _glassField(label: 'Opening Hours', value: coffeeShop.openingHours ?? ""),
                const SizedBox(height: 16),
                _glassContainer(
                  child: Column(
                    children: [
                      const Text(
                        'Rating',
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      _buildStarRow(coffeeShop.rating ?? 0),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  coffeeShop.description ?? "",
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _glassContainer({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: _backgroundGradient, 
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _glassField({required String label, required String value}) {
    return _glassContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
                color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildStarRow(double rating) {
    const int maxStars = 5;
    const Color starColor = Colors.amber;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(maxStars, (index) {
        if (index < rating.floor()) {
          return const Icon(Icons.star, color: starColor, size: 24);
        } else if (index < rating) {
          return const Icon(Icons.star_half, color: starColor, size: 24);
        } else {
          return Icon(Icons.star_border,
              color: starColor.withOpacity(0.7), size: 24);
        }
      }),
    );
  }
}
