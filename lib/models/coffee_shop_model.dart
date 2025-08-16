class CoffeeShop {
  final int? id;
  final String name;
  final double lat;
  final double lng;
  final String? address;
  final String? imageUrl;
  final double? rating;
  final String? openingHours;
  final String? description;

  CoffeeShop({
    this.id,
    required this.name,
    required this.lat,
    required this.lng,
    this.address,
    this.imageUrl,
    this.rating,
    this.openingHours,
    this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'lat': lat,
      'lng': lng,
      'address': address,
      'imageUrl': imageUrl,
      'rating': rating,
      'openingHours': openingHours,
      'description': description,
    };
  }

  factory CoffeeShop.fromMap(Map<String, dynamic> map) {
    return CoffeeShop(
      id: map['id'] as int?,
      name: map['name'] as String,
      lat: (map['lat'] as num).toDouble(),
      lng: (map['lng'] as num).toDouble(),
      address: map['address'] as String?,
      imageUrl: map['imageUrl'] as String?,
      rating: map['rating'] != null ? (map['rating'] as num).toDouble() : null,
      openingHours: map['openingHours'] as String?,
      description: map['description'] as String?,
    );
  }
}
