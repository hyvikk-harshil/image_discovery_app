import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import '../../../core/routes/app_routes.dart';
import '../controllers/wallpaper_controller.dart';

// ✅ PROFESSIONAL STANDARD: Use GetView for feature screens
class WallpaperFavoriteView extends GetView<WallpaperController> {
  const WallpaperFavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Favorites",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(() {
        if (controller.favoriteWallpapers.isEmpty) {
          return Center(
            child: Column(
              children: [
                const Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                SizedBox(height: size.height * 0016),
                Text(
                  "No favorite added yet!",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: MasonryGridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            itemCount: controller.favoriteWallpapers.length,
            itemBuilder: (context, index) {
              final item = controller.favoriteWallpapers[index];
              return GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.detail, arguments: item),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CachedNetworkImage(
                        imageUrl: item.downloadUrl,
                        placeholder: (context, url) => Container(
                          height: 150,
                          color: Colors.grey.shade300,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withValues(alpha: 0.8),
                          radius: 18,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.favorite,
                              color: Colors.red,
                              size: 20,
                            ),
                            onPressed: () => controller.toggleFavorite(item),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}



/// this is not profetional standareds
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
// import 'package:get/get.dart';
//
// import '../../../core/routes/app_routes.dart';
// import '../controllers/wallpaper_controller.dart';
//
// class WallpaperFavoriteView extends StatelessWidget {
//   const WallpaperFavoriteView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final controller = Get.find<WallpaperController>();
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "My Favorites",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.favoriteWallpapers.isEmpty) {
//           return Center(
//             child: Column(
//               children: [
//                 const Icon(Icons.favorite_border, size: 64, color: Colors.grey),
//                 SizedBox(height: size.height * 0016),
//                 Text(
//                   "No favorite added yet!",
//                   style: TextStyle(color: Colors.grey, fontSize: 16),
//                 ),
//               ],
//             ),
//           );
//         }
//
//         return Padding(
//           padding: EdgeInsets.symmetric(horizontal: 10),
//           child: MasonryGridView.count(
//             crossAxisCount: 2,
//             mainAxisSpacing: 10,
//             crossAxisSpacing: 10,
//             itemCount: controller.favoriteWallpapers.length,
//             itemBuilder: (context, index) {
//               final item = controller.favoriteWallpapers[index];
//               return GestureDetector(
//                 onTap: () => Get.toNamed(AppRoutes.detail, arguments: item),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(16.0),
//                   child: Stack(
//                     alignment: Alignment.bottomRight,
//                     children: [
//                       CachedNetworkImage(
//                         imageUrl: item.downloadUrl,
//                         placeholder: (context, url) => Container(
//                           height: 150,
//                           color: Colors.grey.shade300,
//                           child: const Center(
//                             child: CircularProgressIndicator(),
//                           ),
//                         ),
//                         errorWidget: (context, url, error) =>
//                         const Icon(Icons.error),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: CircleAvatar(
//                           backgroundColor: Colors.white.withValues(alpha: 0.8),
//                           radius: 18,
//                           child: IconButton(
//                             padding: EdgeInsets.zero,
//                             icon: const Icon(
//                               Icons.favorite,
//                               color: Colors.red,
//                               size: 20,
//                             ),
//                             onPressed: () => controller.toggleFavorite(item),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         );
//       }),
//     );
//   }
// }
