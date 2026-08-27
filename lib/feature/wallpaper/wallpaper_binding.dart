import 'package:get/get.dart';
import 'package:image_discovery_app/feature/wallpaper/controllers/wallpaper_controller.dart';

import '../../core/services/storage_service.dart';
import 'models/navigation_bar_controller.dart';

class WallpaperBinding extends Bindings {
  @override
  void dependencies() {
    // Inject the global persistent storage service first
    Get.lazyPut<StorageService>(() => StorageService());

    Get.lazyPut<WallpaperController>(() => WallpaperController());
    Get.lazyPut(() => NavigationBarController());
  }
}