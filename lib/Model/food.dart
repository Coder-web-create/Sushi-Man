import 'package:sushi_app/Model/Ingredients.dart';

import 'Menu.dart';

class Food implements Menu{
  @override
  final int id;
  @override
  final String imageUrl;
  @override
  final String name;
  @override
  final String japaneseName;
  @override
  final String description;
  @override
  final List<Ingredients> ingredients;
  @override
  final double price;
  @override
  final double rating;

  Food({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.japaneseName,
    required this.description,
    required this.ingredients,
    required this.price,
    required this.rating
  });
}
