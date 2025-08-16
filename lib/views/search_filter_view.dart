import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/coffee_shop_model.dart';

class SearchFilterView extends StatelessWidget {
  final RxList<CoffeeShop> allShops = <CoffeeShop>[].obs;
  final RxList<CoffeeShop> filtered = <CoffeeShop>[].obs;
  final search = ''.obs;
  final minRating = 0.0.obs;

  SearchFilterView({Key? key}) : super(key: key) {
   
    if (Get.isRegistered()) {
      try {
        final mapController = Get.find<dynamic>();
        if (mapController != null && mapController.coffeeShops != null) {
          allShops.assignAll(mapController.coffeeShops);
          filtered.assignAll(mapController.coffeeShops);
        }
      } catch (_) {}
    }
  }

  void apply() {
    filtered.assignAll(allShops.where((s) {
      final matchSearch =
          s.name.toLowerCase().contains(search.value.toLowerCase());
      final matchRating = (s.rating ?? 0) >= minRating.value;
      return matchSearch && matchRating;
    }).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search & Filter')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(labelText: 'Search'),
              onChanged: (v) {
                search.value = v;
                apply();
              },
            ),
          ),
          Row(children: [
            const SizedBox(width: 12),
            const Text('Min rating'),
            Expanded(
              child: Obx(() => Slider(
                    value: minRating.value,
                    min: 0,
                    max: 5,
                    divisions: 5,
                    label: minRating.value.toString(),
                    onChanged: (v) {
                      minRating.value = v;
                      apply();
                    },
                  )),
            )
          ]),
          Expanded(
            child: Obx(() => ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (c, i) {
                    final s = filtered[i];
                    return ListTile(
                      title: Text(s.name),
                      subtitle: Text('Rating: ${s.rating ?? '-'}'),
                      onTap: () => Get.to(() => Get.find() 
                          ),
                    );
                  },
                )),
          )
        ],
      ),
    );
  }
}
