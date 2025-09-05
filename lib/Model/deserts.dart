import 'package:sushi_app/Model/Ingredients.dart';

import 'Menu.dart';

class Deserts implements Menu{
  @override
  final int id;
  @override
  final String imageUrl;
  @override
  final String name;
  @override
  final String japaneseName;
  @override
  final List<Ingredients> ingredients;
  @override
  final String description;
  @override
  final double price;
  @override
  final double rating;

  Deserts({
    required  this.id,
    required this.imageUrl,
    required this.name,
    required this.japaneseName,
    required this.ingredients,
    required this.description,
    required this.price,
    required this.rating
  });
}
