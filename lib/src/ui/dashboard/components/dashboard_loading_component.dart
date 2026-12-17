import 'package:flutter/material.dart';

class DashboardLoadingComponent extends StatelessWidget {
  const DashboardLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
