import 'package:core/core.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    context.selectedTheme;

    return Scaffold(
      key: const ValueKey(ConstantDataTesId.pageMain),
      body: navigationShell,
    );
  }
}
