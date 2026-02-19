import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/nav_provider.dart';
import '../home/home_screen.dart';
import '../jobs/jobs_screen.dart';
import '../me/me_screen.dart';
import '../network/network_screen.dart';
import '../notifications/notifications_screen.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const pages = <Widget>[
      HomeScreen(),
      NetworkScreen(),
      JobsScreen(),
      NotificationsScreen(),
      MeScreen(),
    ];

    return Consumer<NavProvider>(
      builder: (context, nav, _) {
        return Scaffold(
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: KeyedSubtree(
              key: ValueKey<int>(nav.currentIndex),
              child: pages[nav.currentIndex],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: nav.currentIndex,
            onDestinationSelected: nav.setIndex,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.people_outline_rounded),
                selectedIcon: Icon(Icons.people_rounded),
                label: 'Network',
              ),
              NavigationDestination(
                icon: Icon(Icons.work_outline_rounded),
                selectedIcon: Icon(Icons.work_rounded),
                label: 'Jobs',
              ),
              NavigationDestination(
                icon: Icon(Icons.notifications_none_rounded),
                selectedIcon: Icon(Icons.notifications_rounded),
                label: 'Alerts',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Me',
              ),
            ],
          ),
        );
      },
    );
  }
}
