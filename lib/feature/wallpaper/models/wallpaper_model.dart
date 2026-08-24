import 'package:get/get.dart';

class WallpaperModel {
  final String id;
  final String author;
  final int width;
  final int height;
  final String downloadUrl;

  // GetX reactive variable inside the model for instant UI state toggling
  var isFavorite = false.obs;
  var isGrayscale = false.obs;
  var blurValue = 0.obs;

  WallpaperModel({
    required this.id,
    required this.author,
    required this.width,
    required this.height,
    required this.downloadUrl,
  });

/*  String get filteredUrl {
    String finalUrl = downloadUrl;

    if(isGrayscale.value){
      finalUrl += finalUrl.contains('?') ? '&grayscale' : '?grayscale';
    }

    if(blurValue.value > 0){
      finalUrl += finalUrl.contains('?') ? '&blur=${blurValue.value}' : '?blur=${blurValue.value}';
    }
    return finalUrl;
  }*/

  String get filteredUrl {
    String finalUrl = "https://picsum.photos";
    List<String> queryParams = [];
    // Check if grayscale filter is toggled on
    if (isGrayscale.value) {
      queryParams.add("grayscale");
    }
    // Check if blur slider value is greater than 0
    if (blurValue.value > 0) {
      queryParams.add("blur=${blurValue.value}");
    }
    // Combine query parameters if any exist
    if (queryParams.isNotEmpty) {
      finalUrl += "?${queryParams.join("&$id")}";
    }
    return finalUrl;
  }

  factory WallpaperModel.fromJson(Map<String, dynamic> json) {
    return WallpaperModel(
      id: json['id'] ?? '',
      author: json['author'] ?? 'Unknown Author',
      width: json['width'] ?? 0,
      height: json['height'] ?? 0,
      downloadUrl: json['download_url'] ?? '',
    );
  }
}
