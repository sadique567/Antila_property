import 'package:dhanraj/app/modules/home/views/sliderImg.dart';
import 'package:dhanraj/app/util/propertyVideoPlayer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import '../controllers/details_page_controller.dart';

class DetailsPageView extends GetView<DetailsPageController> {
  const DetailsPageView({super.key});
  @override
  Widget build(BuildContext context) {
    double l = 20, r = 20, t = 10, b = 10;
    return Scaffold(
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle(
          systemNavigationBarColor: Colors.white,
          systemNavigationBarDividerColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
        title: const Text('Details'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          imageDetailsCart(
            images: [
              "https://cdn.confident-group.com/wp-content/uploads/2025/01/09175702/villa-cover.jpg",
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiNucU_80vrh2n3RprgvqWf4EYUMw8rE29Bg&s",
            ],
            title: "Beautiful Nature",
            subTitle: "Experience the beauty of the world",
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Price 36.5 L",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 5),
                Divider(color: Colors.grey),

                SizedBox(
                  height: 50,
                  child: Obx(
                    () => ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        tabButton("Overview", 0),
                        SizedBox(width: 10),

                        tabButton("Highlights", 1),
                        SizedBox(width: 10),

                        tabButton("Property Tour", 2),
                        SizedBox(width: 10),

                        tabButton("Data Insights", 3),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 15),

                Obx(() {
                  switch (controller.selectedIndex.value) {
                    case 0:
                      return overviewTab();

                    case 1:
                      return highlightsTab();

                    case 2:
                      return propertyTourTab();

                    case 3:
                      return dataInsightsTab();

                    default:
                      return overviewTab();
                  }
                }),
              ],
            ),
          ),
        ],
      ),
      //------------------ Bottom Navigation---------------------------
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              // blurRadius: 0.9,
              spreadRadius: 0.9,
              offset: Offset(-1, -1),
            ),
          ],
        ),
        height: MediaQuery.of(context).size.height * 0.08,
        // color: Colors.red,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.only(left: l, right: r, top: t, bottom: b),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Icon(Icons.chat, color: Colors.green),
                    SizedBox(width: 5),
                    Text("Chat"),
                  ],
                ),
              ),
              Spacer(),

              Container(
                padding: EdgeInsets.only(left: l, right: r, top: t, bottom: b),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text("View Phone"),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.only(left: l, right: r, top: t, bottom: b),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text("Contact Seller"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tabButton(String title, int index) {
    // final controller = Get.find<DetailsPageController>();

    bool isSelected = controller.selectedIndex.value == index;

    return OutlinedButton(
      onPressed: () {
        controller.changeTab(index);
      },

      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected ? Colors.white : Colors.grey.shade300,

        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),

        side: BorderSide(
          color: isSelected ? Colors.blueAccent : Colors.transparent,
          width: 2,
        ),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),

      child: Text(
        title,
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
      ),
    );
  }
}

Widget imageDetailsCart({
  List<String>? images,
  String? title,
  String? subTitle,
}) {
  return Stack(
    children: [
      // 🔥 Image with Bottom Rounded Corners
      ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(15),
          bottomRight: Radius.circular(15),
        ),
        child: Sliderimg(images: images ?? [], imgHeight: 400),
      ),
      // 🔥 Title + Subtitle Positioned at Bottom
      Positioned(
        left: 16,
        right: 16,
        bottom: 20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title ?? "",
              style: const TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              subTitle ?? "",
              style: const TextStyle(color: Colors.black, fontSize: 16),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget overviewTab() {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      "This is overview of the property. Beautiful 3BHK apartment located in a prime area with modern amenities.",
      style: TextStyle(fontSize: 15),
    ),
  );
}

Widget highlightsTab() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      highlightItem("3 Bedrooms"),
      highlightItem("2 Bathrooms"),
      highlightItem("Parking Available"),
      highlightItem("Near Metro Station"),
      highlightItem("24x7 Security"),
    ],
  );
}

Widget highlightItem(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Icon(Icons.check_circle, color: Colors.green),

        SizedBox(width: 8),

        Text(text),
      ],
    ),
  );
}

Widget propertyTourTab() {
  return Container(
    height: 220,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: PropertyVideoPlayer(
        videoUrl:
            "https://media.istockphoto.com/id/1972468406/video/aerial-drone-shot-of-building-construction-finished-with-vfx-city-real-estate-development.mp4?s=mp4-640x640-is&k=20&c=_xIqR1JeNWTkEbMp_36rqkJgINbhLuV3zEu8YE6FDis=",
      ),
    ),
  );
}

// Widget propertyTourTab() {
//   return Container(
//     height: 180,
//     decoration: BoxDecoration(
//       color: Colors.grey.shade200,
//       borderRadius: BorderRadius.circular(10),
//     ),
//     child: Center(
//       child: Icon(Icons.play_circle_fill, size: 60, color: Colors.red),
//     ),
//   );
// }

Widget dataInsightsTab() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      insightRow("Price Trend", "↑ 8% last year"),
      insightRow("Rental Yield", "6.5%"),
      insightRow("Area Growth", "High"),
    ],
  );
}

Widget insightRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.w500)),

        Text(value, style: TextStyle(color: Colors.blue)),
      ],
    ),
  );
}
