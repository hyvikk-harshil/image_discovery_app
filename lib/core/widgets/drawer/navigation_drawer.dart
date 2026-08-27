import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_discovery_app/feature/wallpaper/models/navigation_bar_controller.dart';

class NavDrawer extends StatefulWidget {
  const NavDrawer({super.key,});
  @override
  State<NavDrawer> createState() => _NavDrawerState();
}
class _NavDrawerState extends State<NavDrawer> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    // Keeps your preview auto-open feature intact
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scaffoldKey.currentState?.openDrawer();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // We wrap NavigationDrawer in a Consumer so only this specific part updates
    return GetBuilder<NavigationBarController>(
      builder: (control) {
        return NavigationDrawer(
          selectedIndex: control.selectedIndex.value, // Pulled from Provider
          backgroundColor: Theme.of(context).colorScheme.onInverseSurface,
          indicatorColor: Theme.of(context).colorScheme.primaryContainer,
          onDestinationSelected: (i) {
            //drawerProvider.setIndex(i); // Updates the index globally without parent setState
            Navigator.pop(context); // Closes the drawer safely

              if (i == 0) Get.toNamed("/");
              if (i == 1) Get.toNamed("/favorites");
              if (i == 2) Get.toNamed("/favorites");

          },
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 16, 16),
              child:
              InkWell(
                onTap: () {
                },
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor:Theme.of(context).colorScheme.primaryContainer,
                      child: const Text(
                        'BH',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Barad Harshil',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'baradharhil@gmail.com',
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ),
            const Divider(),
            NavigationDrawerDestination(
                icon: const Icon(Icons.home_outlined), label: const Text('Home')),
            const NavigationDrawerDestination(
                icon: Icon(Icons.work_history_outlined), label: Text('favorite')),

             Padding(
              padding: EdgeInsets.fromLTRB(28, 16, 28, 8),
              child: Divider(),
            ),
            const NavigationDrawerDestination(
              icon: Icon(Icons.logout, color: Colors.red),
              label: Text('Sign out', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}

