import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/search_profile_controller.dart';

class SearchProfileView extends GetView<SearchProfileController> {
  const SearchProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SearchProfileView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'SearchProfileView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
