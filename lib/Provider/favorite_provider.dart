import 'package:flutter/cupertino.dart';
class FavoriteItem{
  final int id;
  final String imageUrl;
  final String name;
  final double price;

  FavoriteItem({required this.id , required this.imageUrl , required this.name , required this.price});

}

class FavoriteProvider extends ChangeNotifier{
  final List<FavoriteItem> _item = [];
  List<FavoriteItem> get item => _item;

  void  toggleFavorite(FavoriteItem item){
    final index  = _item.indexWhere((fav) => fav.id == item.id);
    if(index >= 0){
      _item.removeAt(index);
    }else{
      _item.add(item);
    }
    notifyListeners();
  }

  bool isFavorite(int id){
    return _item.any((item) => item.id == id);
  }
}
