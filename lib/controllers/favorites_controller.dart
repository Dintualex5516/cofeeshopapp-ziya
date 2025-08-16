import 'package:get/get.dart';
import '../models/coffee_shop_model.dart';
import '../services/database_service.dart';

class FavoritesController extends GetxController {
  var favorites = <CoffeeShop>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() async {
    favorites.value = await DBService().getFavorites();
  }

  void removeFavorite(int id) async {
    await DBService().removeFavorite(id);
    loadFavorites();
  }
}
