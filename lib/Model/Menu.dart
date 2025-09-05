import 'package:sushi_app/Model/Ingredients.dart';

abstract class Menu{
  int get id;
  String get imageUrl;
  String get name;
  String get japaneseName;
  String get description;
  List<Ingredients> get ingredients;
  double get price;
  double get rating;
}
