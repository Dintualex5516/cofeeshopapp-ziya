import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import '../models/coffee_shop_model.dart';
import '../services/database_service.dart';
import 'favorites_controller.dart';
import '../views/coffee_detail_view.dart';

class MapController extends GetxController {
  var currentPosition = LatLng(10.015, 76.341).obs; 
  var markers = <Marker>{}.obs;
  late GoogleMapController mapController;

 
  final coffeeShops = [
    CoffeeShop(
      name: "Cafe Aroma",
      lat: 10.015,
      lng: 76.341,
      address: "Near XYZ",
      rating: 4.2,
      imageUrl: "https://picsum.photos/seed/c1/400/200",
      openingHours: "8:00 - 20:00",
    ),
    CoffeeShop(
      name: "Bean Town",
      lat: 10.018,
      lng: 76.345,
      address: "Near ABC",
      rating: 4.5,
      imageUrl: "https://picsum.photos/seed/c2/400/200",
      openingHours: "9:00 - 22:00",
    ),
    CoffeeShop(
      name: "Brew House",
      lat: 10.012,
      lng: 76.338,
      address: "Main street",
      rating: 4.0,
      imageUrl: "https://picsum.photos/seed/c3/400/200",
      openingHours: "7:30 - 19:00",
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    _determinePosition();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    _addMarkers();
  }

  Future<void> _determinePosition() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }
      if (permission == LocationPermission.deniedForever) return;

      Position position = await Geolocator.getCurrentPosition();
      currentPosition.value = LatLng(position.latitude, position.longitude);
     
      if (mapController != null) {
        mapController.animateCamera(CameraUpdate.newLatLng(currentPosition.value));
      }
    } catch (e) {
      debugPrint('Error getting location: $e');
    }
  }

  void _addMarkers() {
    markers.clear();
    for (var shop in coffeeShops) {
      final m = Marker(
        markerId: MarkerId(shop.name),
        position: LatLng(shop.lat, shop.lng),
        infoWindow: InfoWindow(title: shop.name),
        onTap: () => _showShopDetails(shop),
      );
      markers.add(m);
    }
  }
Future<void> goToCurrentLocation() async {
  await _determinePosition(); 
  mapController.animateCamera(
    CameraUpdate.newLatLngZoom(currentPosition.value, 15),
  );
}



void _showShopDetails(CoffeeShop shop) {
  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      insetPadding: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              shop.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              shop.address ?? "",
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Get.back();
                    Get.to(() => CoffeeDetailView(coffeeShop: shop));
                  },
                  child: const Text("Details"),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    try {
                     
                      await DBService().addFavorite(shop);

                     
                      final favoritesController = Get.find<FavoritesController>();
                      favoritesController.loadFavorites();

                   
                      if (!favoritesController.favorites.any((s) => s.id == shop.id)) {
                        favoritesController.favorites.add(shop);
                      }

                     
                      Get.back();

                      
                      final ctx = Get.context;
                      if (ctx != null) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          const SnackBar(
                            content: Text('Added to favorites'),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 3),
                          ),
                        );
                      } else {
                       
                        Get.snackbar(
                          'Added to favorites',
                          'Your shop has been added to favorites',
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                          duration: const Duration(seconds: 3),
                        );
                      }
                    } catch (e) {
                      // close dialog (safe) and show error
                      try {
                        Get.back();
                      } catch (_) {}
                      Get.snackbar(
                        'Added to favorites',
                          'Your shop has been added to favorites',
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                          duration: const Duration(seconds: 3),
                        );
                    }
                  },
                  child: const Text("Add to Favorites"),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    barrierDismissible: true,
  );
}

}
