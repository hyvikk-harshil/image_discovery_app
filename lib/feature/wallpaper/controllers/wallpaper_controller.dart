import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/connect.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_discovery_app/core/services/storage_service.dart';

import '../../../core/constants/api_constant.dart';
import '../models/wallpaper_model.dart';

class WallpaperController extends GetxController {
var wallpapers = <WallpaperModel>[].obs;
var isLoadingFirstPage = false.obs;
var isLoadingMore = false.obs;

int _currentPage = 1;
final int _perPageLimit = 20;

final ScrollController scrollController = ScrollController();

final StorageService _storageService = Get.find<StorageService>();

@override
void onInit(){
  super.onInit();
  debugPrint("---> onInit in WallpaperController....");
  fetchWallpapers(isFirstLoad: true);
  _setupScrollListener();
}

void fetchWallpapers({required bool isFirstLoad}) async {
  if(isFirstLoad){
    _currentPage = 1;
    isLoadingFirstPage.value = true;
  }else{
    isLoadingMore.value = true;
  }

  try {
    String url = "${ApiConstants.imageList}?page=$_currentPage&limit=$_perPageLimit";
    var response = await GetConnect().get(url);

    if (!response.status.hasError && response.body != null) {
      List rawList = response.body;
      List<WallpaperModel> listWallpaperModel = rawList.map((item) => WallpaperModel.fromJson(item)).toList();

      List<WallpaperModel> activeBatch = rawList.map((item) {
        final model = WallpaperModel.fromJson(item);
        // Read from storage service to check if this image was favorited before app closed
        model.isFavorite.value = _storageService.isIdFavorite(model.id);
        return model;
      }).toList();

      if (isFirstLoad) {
        //wallpapers.assignAll(listWallpaperModel);
        wallpapers.assignAll(activeBatch);
      } else {
        //wallpapers.addAll(listWallpaperModel);
        wallpapers.addAll(activeBatch);
      }
      _currentPage++;
    }
  } catch (e) {
    debugPrint('Error:-> ${e.toString()}');
    Get.snackbar("Network Error", "Could not load images. Please verify your connection.");
  } finally {
    isLoadingFirstPage.value = false;
    isLoadingMore.value = false;
  }
}

void _setupScrollListener(){
  scrollController.addListener((){
    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent * 0.9) {
      if (!isLoadingMore.value) {
        fetchWallpapers(isFirstLoad: false);
      }
    }
  });
}

void toggleFavorite(WallpaperModel targetImage) {
  targetImage.isFavorite.toggle();
  _storageService.toggleFavoriteId(targetImage.id);
}
///get favorite-wallpapers
List<WallpaperModel> get favoriteWallpapers => wallpapers.where((item)=> item.isFavorite.value).toList();

@override
void onClose(){
  scrollController.dispose();
  super.onClose();
}
}