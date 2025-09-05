import 'package:sushi_app/Model/Ingredients.dart';
import 'package:sushi_app/Model/Menu.dart';

class Special  implements Menu{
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
  final double rating;
  @override
  final double price;

  Special({
    required this.id ,required this.imageUrl , required this.name ,
    required this.japaneseName , required this.description , required this.ingredients,
    required this.rating , required this.price
  });
}
