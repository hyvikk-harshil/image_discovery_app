import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/wallpaper_model.dart';

class WallpaperDetailView extends StatelessWidget {
  const WallpaperDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final WallpaperModel wallpaper = Get.arguments;
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: CachedNetworkImage(
                imageUrl: wallpaper.downloadUrl,
                fit: BoxFit.contain,
                placeholder: (context, url) => const CircularProgressIndicator(color:Colors.white),
                errorWidget: (context, url, error) => const Icon(Icons.error,color: Colors.red,),
              )
            ),

            Positioned(
              top: 40,
              left: 16,
              child: CircleAvatar(
                backgroundColor:Colors.black45,
                child: IconButton(
                    onPressed: ()=> Get.back(),
                    icon: Icon(Icons.arrow_back,color: Colors.white,)),
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal:size.width*0.024,vertical: size.height*0.024),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topRight,end: Alignment.bottomLeft,colors: [Colors.black87,Colors.transparent])
                ),
                child: Column(
                  children: [
                    Text('Sort by ${wallpaper.author}',
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),),
                    SizedBox(height:size.height*0.0008),
                    Text('Native Resolution: ${wallpaper.width} x ${wallpaper.height}',
                      style: TextStyle(color: Colors.grey[400],fontSize: 14),),
                   Obx(()=> SwitchListTile(
                        title: const Text('Grayscale Mode',style: TextStyle(color: Colors.white),),
                          value: wallpaper.isGrayscale.value,
                          activeThumbColor: Colors.deepPurpleAccent,
                          contentPadding: EdgeInsets.zero,
                          onChanged: (val)=>wallpaper.isGrayscale.value = val,
                      ),),

                    const Text("Blur Intensity", style: TextStyle(color: Colors.white),),
                    Obx(() {
                      final currentBlur = wallpaper.blurValue.value;
                     return Slider(
                      value: currentBlur  .toDouble(),
                      min: 0,
                      max: 10,
                      divisions: 10,
                      activeColor: Colors.deepPurpleAccent,
                      inactiveColor: Colors.grey.shade800,
                      label: wallpaper.blurValue.value.toString(),
                      onChanged: (double newValue) {
                         wallpaper.blurValue.value = newValue.toInt();
                       },
                     );
                    }),

                    SizedBox(height:size.height*0.0015),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        ElevatedButton.icon(
                            onPressed: () => Get.snackbar("Success", "Applying modified filter to system..",colorText: Colors.white),
                            icon: const Icon(Icons.wallpaper,color: Colors.black,),
                            label: const Text("Apply Wallpaper",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
                        ),
                        Obx(()=> IconButton(
                            onPressed: ()=>wallpaper.isFavorite.toggle(),
                              icon: Icon(
                                wallpaper.isFavorite.value? Icons.favorite:Icons.favorite_border,
                                color: wallpaper.isFavorite.value?Colors.red:Colors.white,
                                size: 30,
                              )))
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
