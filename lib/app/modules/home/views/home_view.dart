import 'package:dhanraj/app/modules/home/views/sliderImg.dart';
import 'package:dhanraj/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                  controller: controller.searchProperty,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Search.....",
                  ),
                ),
              ),

              // 🔥 IMAGE SLIDER
              Obx(
                () => Column(
                  children: [
                    const SizedBox(height: 10),
                    CarouselSlider(
                      options: CarouselOptions(
                        height: 180,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        viewportFraction: 0.9,
                        onPageChanged: (index, reason) {
                          controller.updateImageIndex(index);
                        },
                      ),
                      items: controller.imageList.map((imageUrl) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 15),

                    // 🔥 DOT INDICATOR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: controller.imageList.asMap().entries.map((
                        entry,
                      ) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: controller.currentImageIndex.value == entry.key
                              ? 12
                              : 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color:
                                controller.currentImageIndex.value == entry.key
                                ? Colors.blue
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 5),

                    const Text(
                      'Your Dream Apartment in the Perfect Location',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),

                    // Display properties from controller
                    Obx(
                      () => Column(
                        children: controller.properties.map((property) {
                          return homeViewDetails(
                            key: ValueKey(property.id),
                            propertyId: property.id,
                            sellerImages: property.sellerImage,
                            honerName: property.honerName,
                            isWishlisted: property.isWishlisted,
                            images: property.images,
                            title: property.title,
                            price: property.price,
                            showDetails: () {
                              Get.toNamed(Routes.DETAILS_PAGE);
                            },
                            whatsAppConnect: () {
                              controller.openWhatsApp("8726403478");
                              // Add your WhatsApp functionality here
                              print('WhatsApp clicked for ${property.id}');
                            },
                            onWishlistToggle: () {
                              controller.toggleWishlist(property.id);
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              Container(child: const Center(child: Text("Apartment Plans"))),
            ],
          ),
        ),
      ),
    );
  }
}

Widget homeViewDetails({
  Key? key,
  required String propertyId,
  required String sellerImages,
  required String honerName,
  required bool isWishlisted,
  required List<String> images,
  required double price,
  required String title,
  required VoidCallback showDetails,
  required VoidCallback whatsAppConnect,
  required VoidCallback onWishlistToggle,
}) {
  return Container(
    key: key,
    margin: const EdgeInsets.all(5),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      border: Border.all(width: 1),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.network(
                sellerImages,
                height: 40,
                width: 40,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 40,
                    width: 40,
                    color: Colors.grey,
                    child: const Icon(Icons.person, size: 20),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Text(
              honerName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Sliderimg(images: images, imgHeight: 220),
        const SizedBox(height: 10),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${price.toStringAsFixed(1)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const Spacer(),
            IconButton(
              onPressed: onWishlistToggle,
              icon: Icon(
                isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: isWishlisted ? Colors.red : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Divider(),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: showDetails,
                child: const Text('Show Details'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: whatsAppConnect,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text("WhatsApp"),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
