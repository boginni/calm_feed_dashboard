import 'package:flutter/material.dart';

class RelayEditorLoadingComponent extends StatelessWidget {
  const RelayEditorLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
