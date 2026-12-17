import 'package:flutter/material.dart';

class AdminLoadingComponent extends StatelessWidget {
  const AdminLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
