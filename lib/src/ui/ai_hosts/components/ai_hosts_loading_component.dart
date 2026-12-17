import 'package:flutter/material.dart';

class AiHostsLoadingComponent extends StatelessWidget {
  const AiHostsLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
