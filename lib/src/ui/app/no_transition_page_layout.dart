import 'package:flutter/material.dart';

/// Pages appear in place: the drawer pages replace each other like a web app's, without sliding in as if pushed.
class NoTransitionPageLayout extends PageTransitionsBuilder {
  const NoTransitionPageLayout();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return child;
  }
}
