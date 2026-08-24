import 'package:get/get.dart';
import 'package:image_discovery_app/feature/wallpaper/controllers/wallpaper_controller.dart';

class WallpaperBinding extends Bindings {
  @override
  void dependencies(){
    Get.lazyPut<WallpaperController>(() => WallpaperController());
  }
}