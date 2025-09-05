import 'package:sushi_app/Model/Ingredients.dart';

import '../Model/food.dart';

List<Food> foodList = [
  Food(
    id: 1,
      imageUrl: "assets/food.png", name:"Normal Sushi",
      description: "Sushi is a traditional Japanese dish featuring vinegared\nrice combined with fresh ingredients like raw or cooked\nseafood, vegetables, and sometimes egg", ingredients: [
        Ingredients(imageUrl: "assets/rice.png", name: "Rice"),
        Ingredients(imageUrl: "assets/nori.png", name: "Nori"),
      ] , price: 10.0, rating: 4.0, japaneseName: '寿司'
  ),
  Food(
    id: 2,
      imageUrl: "assets/sushi.png", name:"Shrimp sushi",
      description: "Shrimp sushi, known in Japanese as Ebi Nigiri(海老握り)\nis a popular type of nigiri sushi made with a formed\nmound of vinegared rice topped with cooked and\nbutterflied shrimp", ingredients: [
        Ingredients(imageUrl: "assets/rice.png", name: "Rice"),
        Ingredients(imageUrl: "assets/nori.png", name: "Nori"),
        Ingredients(imageUrl: "assets/shrimp.png", name: "Shrimp"),
      ] ,price: 5.0, rating: 4.5, japaneseName: 'エビ寿司'
  ),
  Food(
    id: 3,
      imageUrl: "assets/ramen.png", name:"Ramen",
      description: "Ramen is one of Japan’s most iconic and beloved\ndishes a hearty noodle soup known for its rich\nbroth, chewy noodles, and variety of flavorful toppings.",
      ingredients: [
        Ingredients(imageUrl: "assets/chicken.png", name: "Chicken"),
        Ingredients(imageUrl: "assets/nori.png", name: "Nori"),
        Ingredients(imageUrl: "assets/onion.png", name: "Onion"),
        Ingredients(imageUrl: "assets/soy-sauce.png", name: "Soy Sauce"),
        Ingredients(imageUrl: "assets/oil.png", name: "Vegetable Oil"),
      ],
      price: 6.0, rating: 4.8, japaneseName: '拉麺'
  ),
  Food(
    id: 4,
      imageUrl: "assets/rice-bowl.png", name:"Rice Bowl",
      description: "Donburi is a traditional Japanese comfort food\nconsisting of a bowl of steamed white rice topped\nwith various savory ingredients like meat,\nseafood, vegetables, or eggs. ",
      ingredients:[
        Ingredients(imageUrl: "assets/rice.png", name: "Rice"),
        Ingredients(imageUrl: "assets/salt.png", name: "Salt"),
        Ingredients(imageUrl: "assets/sugar.png", name: "Sugar")
      ],price: 8.5, rating: 5.0, japaneseName: '丼もの'
  ),
  Food(
    id: 5,
      imageUrl: "assets/senbei.png", name:"Senbei",
      description: "Senbei (煎餅) are traditional Japanese rice crackers\nthat come in a wide variety of shapes, flavors.",
        ingredients: [
        Ingredients(imageUrl: "assets/food-2.png", name: "Rice Flour"),
        Ingredients(imageUrl: "assets/oil.png", name: "Vegetable Oil"),
      ] ,price: 20.0, rating: 4.3, japaneseName: 'せんべい'
  ),
  Food(
    id: 6,
      imageUrl: "assets/red-bean-soup.png", name: "Soup",
      description:"Nikujaga is a comforting Japanese stew made with\nthinly sliced beef or pork simmered with potatoes,\nonions, and carrots", ingredients:[
        Ingredients(imageUrl: "assets/meat.png", name: "Meat"),
        Ingredients(imageUrl: "assets/fried-tofu.png", name: "Tofu"),
        Ingredients(imageUrl: "assets/onion.png", name: "Onion"),
        Ingredients(imageUrl: "assets/black-pepper.png", name: "Black Pepper"),
      ],price: 30.5, rating: 5.0, japaneseName: 'スープ'
  ),
];
