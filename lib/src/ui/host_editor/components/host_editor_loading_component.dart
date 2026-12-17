import 'package:flutter/material.dart';

class HostEditorLoadingComponent extends StatelessWidget {
  const HostEditorLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
