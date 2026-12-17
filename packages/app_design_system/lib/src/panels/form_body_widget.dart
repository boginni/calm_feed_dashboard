import 'package:flutter/material.dart';

/// A form page's body: a thin progress bar while saving, and the fields in a readable width that scrolls when
/// the window is short.
class FormBodyWidget extends StatelessWidget {
  const FormBodyWidget({
    super.key,
    required this.isSaving,
    required this.child,
    this.maxWidth = 720,
  });

  final bool isSaving;

  final Widget child;

  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 2,
          child: isSaving ? const LinearProgressIndicator(minHeight: 2) : null,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isNarrow ? 16 : 24),
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
