import 'package:flutter/material.dart';

class ProviderEditorLoadingComponent extends StatelessWidget {
  const ProviderEditorLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
