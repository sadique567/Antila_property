import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/gallary_controller.dart';

class GallaryView extends GetView<GallaryController> {
  const GallaryView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: const Text('GallaryView'),
        elevation: 0,
        centerTitle: true,
      ),
      body: const Center(
        child: Text('GallaryView is working', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
