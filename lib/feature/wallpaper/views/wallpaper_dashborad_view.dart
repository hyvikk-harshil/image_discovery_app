import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/drawer/navigation_drawer.dart';
import '../controllers/wallpaper_controller.dart';
import '../models/navigation_bar_controller.dart';

class WallpaperDashboardView extends GetView<WallpaperController> {
  const WallpaperDashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bottomNavigationControl = Get.find<NavigationBarController>();
    //Get.put(WallpaperController());
   return Scaffold(
     appBar: AppBar(
       title: const Text("Image Discovery",
         style: TextStyle(fontWeight: FontWeight.bold),),
       centerTitle: true,
       actions: [
         IconButton(
           icon: const Icon(Icons.favorite, color: Colors.red),
           onPressed: () => Get.toNamed(AppRoutes.favorites), // Navigates to favorites grid screen
         ),

       ],
     ),
     drawer: NavDrawer(),
     body: Obx(() {
       if(controller.isLoadingFirstPage.value){
         return const Center(child: CircularProgressIndicator(),);
       }
       return Padding(
         padding: EdgeInsets.symmetric(horizontal: size.width*0.02),
         child: Column(
         children: [
           Expanded(
             child: MasonryGridView.count(
                 controller: controller.scrollController,
                 crossAxisCount: size.width > 600 ? 3 : 2,
                 mainAxisSpacing: 10,
                 crossAxisSpacing: 10,
                 itemCount: controller.wallpapers.length,
                 itemBuilder: (context, index) {
                   final item = controller.wallpapers[index];
                   return GestureDetector(
                     onTap: () {
                       Get.toNamed(AppRoutes.detail,arguments: item);
                       //Get.to(()=> WallpaperDetailView(wallpaper: item));
                     },
                     child: ClipRRect(
                       borderRadius: BorderRadius.circular(16.0),
                       child: Stack(
                         alignment: Alignment.bottomRight,
                         children: [
                           CachedNetworkImage(
                             imageUrl: item.downloadUrl,
                             placeholder: (context, url) =>
                                 Container(
                                   height: 150 + (index % 3 * 50).toDouble(),
                                   // Simulated staggered placeholder depth
                                   color: Colors.grey[200],
                                   child: const Center(
                                       child: CircularProgressIndicator()),
                                 ),
                             errorWidget: (context, url, error) =>
                             const Icon(Icons.error),
                           ),
                           // Favorite action layer item button
                           Padding(
                             padding: const EdgeInsets.all(8.0),
                             child: CircleAvatar(
                               backgroundColor: Colors.white.withValues(alpha: 0.8),
                               radius: 18,
                               child: IconButton(
                                 padding: EdgeInsets.zero,
                                 icon: Obx(() => Icon(
                                       item.isFavorite.value
                                           ? Icons.favorite
                                           : Icons.favorite_border,
                                       color: item.isFavorite.value
                                           ? Colors.red
                                           : Colors.grey[800],
                                       size: 20,
                                     ),),
                                 onPressed: () => controller.toggleFavorite(item),
                               ),
                             ),
                           ),
                         ],
                       ),
                     ),
                   );
                 }),
           ),
           if (controller.isLoadingMore.value)
             const Padding(
               padding: EdgeInsets.all(12.0),
               child: Center(child: CircularProgressIndicator()),
             ),
         ],
         ),
       );
     }
     ),

     bottomNavigationBar: Obx((){
       return Container(
         clipBehavior: .hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15)
        ),
         child: NavigationBar(
             height: size.height * 0.07,
             backgroundColor: Colors.grey.shade300,
             maintainBottomViewPadding: true,
             indicatorColor: Colors.white,
             selectedIndex: bottomNavigationControl.selectedIndex.value,
             onDestinationSelected: (index) => bottomNavigationControl.changeTabIndex(index),
             destinations: [
               GestureDetector(
                   onTap: (){Get.snackbar("Success", "message");},child: const NavigationDestination(icon: Icon(Icons.home_outlined),label: "Home",)),
               const NavigationDestination(icon: Icon(Icons.card_giftcard),label: "Gift",),
               const NavigationDestination(icon: Icon(Icons.no_crash),label: "PUC",),
             ]),
       );
       })
   );
  }

}