import 'package:flutter/cupertino.dart';

class CartItem{
  final int id;
  final String imageUrl;
  final String name;
  final double price;
  int quantity;

  CartItem({ required this.id ,required  this.imageUrl,required this.name , required this.price , this.quantity = 1});
}

class CartProvider extends ChangeNotifier{
  final List<CartItem> _item  = [];

  List<CartItem> get item => _item;

  void addItem( int id,String imageUrl , String name , double price , {int quantity = 1}){
    final index = _item.indexWhere((c) => c.id == id);
    if(index >= 0){
      _item[index].quantity += quantity;
    }else{
      _item.add(CartItem(
          id:  id,
          imageUrl: imageUrl ,
          name: name,
          price: price ,
          quantity:  quantity
      ));
    }
    notifyListeners();
  }

  void removeItem(int id){
    _item.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void incrementQuantity(int id){
    final index = _item.indexWhere((item) => item.id == id);
    if(index >= 0){
      _item[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(int id){
    final index = _item.indexWhere((item) => item.id == id);
    if(index >= 0){
      if(_item[index].quantity > 1){
        _item[index].quantity--;
      }else{
        _item.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearCart(){
    _item.clear();
    notifyListeners();
  }


  double get totalAmount{
    return _item.fold(0.0, (sum , item) =>  sum + (item.price * item.quantity ));
  }


  int get totalQuantity{
    return _item.fold(0, (sum , item) => sum + item.quantity);
  }


  double calculateDiscount(double totalAmount){
    double discount = 0;
    switch(totalAmount.toInt()){
      case <= 50:
        discount = 0;
        break;
      case <= 100 :
        discount = totalAmount * .03;
        break;
      case <200:
        discount = totalAmount * .1;
        break;
      default:
        discount = totalAmount * .2;
        break;
    }
    return discount;
  }
}
