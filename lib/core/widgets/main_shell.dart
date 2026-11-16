import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedding/core/responsive/responsive.dart';
import 'package:wedding/core/widgets/nav_controller.dart';
import 'package:wedding/features/home/presentation/pages/home_page.dart';
import 'package:wedding/features/settings/presentation/pages/settings_page.dart';

class _Dest {
  const _Dest(this.icon, this.selectedIcon, this.label);
  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

const _destinations = [
  _Dest(Icons.home_outlined, Icons.home_rounded, 'Home'),
  _Dest(Icons.settings_outlined, Icons.settings_rounded, 'Settings'),
];

class MainShell extends GetView<NavController> {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final body = Obx(
      () => IndexedStack(
        index: controller.index.value,
        children: const [HomePage(), SettingsPage()],
      ),
    );

    // Watch and phone: bottom navigation bar
    if (context.isWatch || context.isMobile) {
      return Scaffold(
        body: body,
        bottomNavigationBar: Obx(
          () => NavigationBar(
            selectedIndex: controller.index.value,
            onDestinationSelected: controller.change,
            destinations: [
              for (final d in _destinations)
                NavigationDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.selectedIcon),
                  label: d.label,
                ),
            ],
          ),
        ),
      );
    }

    // Tablet and desktop: side navigation rail
    final extended = context.isDesktop;
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: Obx(
              () => NavigationRail(
                selectedIndex: controller.index.value,
                onDestinationSelected: controller.change,
                extended: extended,
                labelType: extended
                    ? NavigationRailLabelType.none
                    : NavigationRailLabelType.all,
                destinations: [
                  for (final d in _destinations)
                    NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: body),
        ],
      ),
    );
  }
}
