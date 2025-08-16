import 'package:get/get.dart';
import '../views/map_view.dart';
import '../views/favorites_view.dart';

class AppPages {
  static final routes = [
    GetPage(name: '/', page: () => MapView()),
    GetPage(name: '/favorites', page: () => FavoritesView()),
  ];
}
