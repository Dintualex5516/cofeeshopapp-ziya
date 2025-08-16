
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../controllers/map_controller.dart';

class MapView extends StatelessWidget {
  final MapController controller = Get.put(MapController());

  MapView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nearest Coffee Shop"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.toNamed('/search'),
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.toNamed('/favorites'),
          ),
        ],
      ),
      body: Stack(
        children: [
          Obx(() {
            final position = controller.currentPosition.value;
            return GoogleMap(
              onMapCreated: controller.onMapCreated,
              initialCameraPosition: CameraPosition(
                target: position,
                zoom: 15,
              ),
              markers: controller.markers.toSet(),
              myLocationEnabled: true,
              myLocationButtonEnabled: false, 
            );
          }),
          Positioned(
            top: 20,
            right: 20,
            child: FloatingActionButton(
              backgroundColor: Colors.white,
              child: const Icon(Icons.my_location, color: Colors.black87),
              onPressed: () {
                controller.goToCurrentLocation();
              },
            ),
          ),
        ],
      ),
    );
  }
}
