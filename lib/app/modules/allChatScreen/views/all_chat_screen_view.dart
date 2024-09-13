import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/all_chat_screen_controller.dart';

class AllChatScreenView extends GetView<AllChatScreenController> {
  const AllChatScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AllChatScreenView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AllChatScreenView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
