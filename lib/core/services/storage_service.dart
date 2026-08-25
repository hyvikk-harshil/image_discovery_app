import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  final _box = GetStorage();

  //database keys
  static const _themeKey = "isDarkMode";
  static const _favoritesKey = "favoriteIds";

  //reactive list to track globally favorite image ids
  var favoriteImageIds = <String>[].obs;

  Future<StorageService> init() async {
    //load saved favorite images ids
    List<dynamic>? savedIds = _box.read<List<dynamic>>(_favoritesKey);
    if(savedIds != null) {
      favoriteImageIds.assignAll(savedIds.cast<String>());
    }

    //listen to change on the favorites list and auto-save them to the disk
    ever(favoriteImageIds, (ids){
      _box.write(_favoritesKey, ids.toList());
    });

    return this;
  }

  //toggle favorite status for an id
  void toggleFavoriteId(String id){
    if(favoriteImageIds.contains(id)){
      favoriteImageIds.remove(id);
    }else{
      favoriteImageIds.add(id);
    }
  }

  bool isIdFavorite(String id) => favoriteImageIds.contains(id);
}