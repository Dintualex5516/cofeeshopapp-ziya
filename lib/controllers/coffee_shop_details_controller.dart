import 'package:coffee_shop/controllers/favorites_controller.dart';
import 'package:get/get.dart';
import '../models/coffee_shop_model.dart';
import '../services/database_service.dart';
import 'package:url_launcher/url_launcher.dart';

class CoffeeShopDetailsController extends GetxController {
  final CoffeeShop shop;
  var isFavorite = false.obs;

  CoffeeShopDetailsController(this.shop);

  @override
  void onInit() {
    super.onInit();
    _checkIfFavorite();
  }

  void _checkIfFavorite() async {
    
    isFavorite.value = await DBService().isFavorite(shop.id, name: shop.name);
  }

  Future<void> toggleFavorite() async {
    if (isFavorite.value) {
   
      final favs = await DBService().getFavorites();
      final match = favs.firstWhere(
        (f) => f.name == shop.name,
        orElse: () => CoffeeShop(name: '', lat: 0, lng: 0),
      );
      if (match.id != null) {
        await DBService().removeFavorite(match.id!);
      }
      isFavorite.value = false;
    } else {
      await DBService().addFavorite(shop);
      isFavorite.value = true;
    }
    
    if (Get.isRegistered<FavoritesController>()) {
      Get.find<FavoritesController>().loadFavorites();
    }
  }

  Future<void> openNavigation() async {
    final url = Uri.parse(
        "https://www.google.com/maps/dir/?api=1&destination=${shop.lat},${shop.lng}");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      Get.snackbar("Error", "Could not open Google Maps");
    }
  }
}
