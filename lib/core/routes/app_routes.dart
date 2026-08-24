import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../feature/wallpaper/views/wallpaper_dashborad_view.dart';
import '../../feature/wallpaper/views/wallpaper_detail_view.dart';
import '../../feature/wallpaper/views/wallpaper_favorite_view.dart';
import '../../feature/wallpaper/wallpaper_binding.dart';

class AppRoutes {
  static const dashboard = '/';
  static const detail = '/detail';
  static const favorites = '/favorites';

}

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => WallpaperDashboardView(),
      binding: WallpaperBinding(),
    ),
    GetPage(
        name: AppRoutes.detail,
        page: () => const WallpaperDetailView(),
        //middlewares: [PremiumGuard()]
    ),
    GetPage(
      name: AppRoutes.favorites,
      page: () => const WallpaperFavoriteView(),
      binding: WallpaperBinding(), // Reuses the same controller state!
    ),
  ];
}