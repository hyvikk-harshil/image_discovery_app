import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:image_discovery_app/feature/wallpaper/views/wallpaper_dashborad_view.dart';

import 'core/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: WallpaperDashboardView(),
      initialRoute: AppRoutes.dashboard,
      getPages: AppPages.routes,
    );
  }
}