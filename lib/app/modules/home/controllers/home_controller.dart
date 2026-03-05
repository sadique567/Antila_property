import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeController extends GetxController {
  var currentImageIndex = 0.obs;
  final searchProperty = TextEditingController();
  
  // Observable list of properties with their wishlist status
  var properties = <PropertyModel>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    // Initialize with sample data
    properties.addAll([
      PropertyModel(
        id: '1',
        sellerImage: "https://www.fullstackexperts.eu/wp-content/uploads/2024/12/Projekt-bez-nazwy-38-1024x1024.png",
        honerName: "Reliwell Technology",
        images: [
          "https://i.ytimg.com/vi/cyNtZ3_ar6o/sddefault.jpg",
          "https://thermohouse.ie/wp-content/uploads/2019/04/hero-image.jpg",
          "https://archi-monarch.com/wp-content/uploads/2023/02/RESIDENTIAL-BUILDING-DESIGN-IN-ARCHITECTURE.webp",
        ],
        title: "3 BHK 1250 sqf",
        price: 46.5,
        isWishlisted: false,
      ),
      PropertyModel(
        id: '2',
        sellerImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS884yE-aP3PQdStnZ7KZecX04EDdYa2YpRgQ&s",
        honerName: "Reliwell Technology",
        images: [
          "https://i.ytimg.com/vi/cyNtZ3_ar6o/sddefault.jpg",
          "https://thermohouse.ie/wp-content/uploads/2019/04/hero-image.jpg",
          "https://archi-monarch.com/wp-content/uploads/2023/02/RESIDENTIAL-BUILDING-DESIGN-IN-ARCHITECTURE.webp",
        ],
        title: "3 BHK 1250 sqf",
        price: 46.5,
        isWishlisted: false,
      ),
      PropertyModel(
        id: '3',
        sellerImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtuphMb4mq-EcVWhMVT8FCkv5dqZGgvn_QiA&s",
        honerName: "Reliwell Technology",
        images: [
          "https://i.ytimg.com/vi/cyNtZ3_ar6o/sddefault.jpg",
          "https://thermohouse.ie/wp-content/uploads/2019/04/hero-image.jpg",
          "https://archi-monarch.com/wp-content/uploads/2023/02/RESIDENTIAL-BUILDING-DESIGN-IN-ARCHITECTURE.webp",
        ],
        title: "3 BHK 1250 sqf",
        price: 46.5,
        isWishlisted: false,
      ),
    ]);
  }
  
  void updateImageIndex(int index) {
    currentImageIndex.value = index;
  }
  
  void toggleWishlist(String propertyId) {
    final index = properties.indexWhere((p) => p.id == propertyId);
    if (index != -1) {
      properties[index].isWishlisted = !properties[index].isWishlisted;
      properties.refresh(); // Refresh the observable list
    }
  }
  
  final List<String> imageList = [
    "https://i.ytimg.com/vi/cyNtZ3_ar6o/sddefault.jpg",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRr1749ZZ_8dLSOLBcwFpKAtMb7--ZPLOd-hQ&s",
    "https://archi-monarch.com/wp-content/uploads/2023/02/RESIDENTIAL-BUILDING-DESIGN-IN-ARCHITECTURE.webp",
    "https://thermohouse.ie/wp-content/uploads/2019/04/hero-image.jpg",
  ];


Future<void> openWhatsApp(String phone) async {
  String message = "Hello";
  
  final Uri url = Uri.parse(
    "https://wa.me/$phone?text=${Uri.encodeComponent(message)}",
  );

  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    Get.snackbar("Error", "WhatsApp not installed");
  }
}

}

// --------Dummy Model----------
class PropertyModel {
  final String id;
  final String sellerImage;
  final String honerName;
  final List<String> images;
  final String title;
  final double price;
  bool isWishlisted;
  
  PropertyModel({
    required this.id,
    required this.sellerImage,
    required this.honerName,
    required this.images,
    required this.title,
    required this.price,
    this.isWishlisted = false,
  });
}