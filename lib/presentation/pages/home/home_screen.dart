import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zeely_test/core/extensions/context_extensions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;

    return Scaffold(
      body: Center(child: ElevatedButton(onPressed: () => Get.toNamed("/avatars"), child: Text(strings.home_testTask))),
    );
  }
}
