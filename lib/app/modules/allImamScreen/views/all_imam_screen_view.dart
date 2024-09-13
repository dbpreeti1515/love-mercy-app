import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/all_imam_screen_controller.dart';

class AllImamScreenView extends GetView<AllImamScreenController> {
  const AllImamScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AllImamScreenView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AllImamScreenView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
