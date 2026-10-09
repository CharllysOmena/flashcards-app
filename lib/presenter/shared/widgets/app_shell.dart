import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../colors.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.format_list_bulleted_rounded),
              label: 'Palavras',
            ),
            NavigationDestination(
              icon: Icon(Icons.style_outlined),
              label: 'Treino',
            ),
          ],
        ),
      ),
    );
  }
}
