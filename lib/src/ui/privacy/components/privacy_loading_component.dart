import 'package:flutter/material.dart';

class PrivacyLoadingComponent extends StatelessWidget {
  const PrivacyLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
