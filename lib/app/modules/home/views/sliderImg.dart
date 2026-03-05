import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class Sliderimg extends StatelessWidget {
  final List<String> images;
  final double imgHeight;
  final bool? autoSlide;

  const Sliderimg({
    super.key,
    required this.images,
    required this.imgHeight,
    this.autoSlide,
  });

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return Container(
        height: imgHeight,
        color: Colors.grey.shade300,
        child: const Center(child: Text('No images available')),
      );
    }

    return CarouselSlider(
      options: CarouselOptions(
        height: imgHeight,
        // autoPlay: true,
        autoPlay: autoSlide ?? false,
        enlargeCenterPage: true,
        viewportFraction: 1,
      ),
      items: images.map((imageUrl) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            width: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey.shade300,
                child: const Center(child: Icon(Icons.broken_image, size: 50)),
              );
            },
          ),
        );
      }).toList(),
    );
  }
}

// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';

// class Sliderimg extends StatefulWidget {
//   // final String? sellerImages;
//   // final String? honerName;
//   final List<String> images;
//   final int imgHeight;

//   // final double? price;
//   // final String? title;
//   // final VoidCallback? showDetails;
//   // final VoidCallback? whatsAppConnect;
//   final bool? autoSlide;

//   const Sliderimg({
//     super.key,
//     // this.sellerImages,
//     // this.honerName,
//     required this.images,
//     required this.imgHeight,
//     // this.price,
//     // this.title,
//     // this.showDetails,
//     // this.whatsAppConnect,
//     this.autoSlide,
//   });

//   @override
//   State<Sliderimg> createState() => _HomeViewDetailsState();
// }

// class _HomeViewDetailsState extends State<Sliderimg> {
//   int currentIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     return
//     //  Container(
//     //   margin: EdgeInsets.all(5),
//     //   padding: EdgeInsets.all(10),
//     //   decoration: BoxDecoration(
//     //     border: Border.all(width: 1),
//     //     borderRadius: BorderRadius.circular(15),
//     //   ),
//     //   child: Column(
//     //     crossAxisAlignment: CrossAxisAlignment.start,
//     //     children: [
//     /// Seller Row
//     // Row(
//     //   children: [
//     //     ClipRRect(
//     //       borderRadius: BorderRadius.circular(50),
//     //       child: Image.network(widget.sellerImages ?? '', height: 40),
//     //     ),
//     //     SizedBox(width: 10),
//     //     Text(
//     //       widget.honerName ?? '',
//     //       style: TextStyle(fontWeight: FontWeight.bold),
//     //     ),
//     //   ],
//     // ),
//     // SizedBox(height: 5),
//     /// IMAGE SLIDER
//     Stack(
//       children: [
//         CarouselSlider(
//           options: CarouselOptions(
//             height: widget.imgHeight.toDouble(),
//             enlargeCenterPage: true,
//             autoPlay: widget.autoSlide ?? false,
//             viewportFraction: 1,
//             onPageChanged: (index, reason) {
//               setState(() {
//                 currentIndex = index;
//               });
//             },
//           ),
//           items: widget.images.map((img) {
//             return ClipRRect(
//               borderRadius: BorderRadius.circular(15),
//               child: Image.network(
//                 img,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//               ),
//             );
//           }).toList(),
//         ),

//         /// IMAGE COUNT
//         Positioned(
//           top: 10,
//           right: 10,
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               color: Colors.black54,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Text(
//               "${currentIndex + 1}/${widget.images.length}",
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ),
//       ],
//       // ),

//       // SizedBox(height: 10),
//       /*
//           Text(
//             widget.title ?? '',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),

//           Text(
//             "${widget.price}",
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),

//           SizedBox(height: 10),

//           Divider(),

//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: widget.showDetails,
//                   child: Text("Show Details"),
//                 ),
//               ),
//               SizedBox(width: 10),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: widget.whatsAppConnect,
//                   child: Text("WhatsApp"),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),*/
//     );
//   }
// }
