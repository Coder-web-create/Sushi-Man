import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:sushi_app/Model/Menu.dart';
import 'package:sushi_app/Provider/cart_provider.dart';
import 'package:sushi_app/Provider/favorite_provider.dart';
import 'package:sushi_app/View/Component/bottom_tab_bar.dart';
class DetailsPage extends StatefulWidget {
  final Menu menu;
  const DetailsPage({super.key , required this.menu});
  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  bool isTaped = false;
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final menu = widget.menu;
    double totalPrice = quantity * menu.price;
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(onPressed: () {
                      Navigator.pop(context);
                    }, icon: Icon(CupertinoIcons.arrow_left, color: Colors.black,)),
                    IconButton(
                        onPressed: (){
                          favoriteProvider.toggleFavorite(
                            FavoriteItem(id: menu.id, imageUrl: menu.imageUrl, name: menu.name, price: menu.price)
                          );
                        }, icon: Icon(
                      favoriteProvider.isFavorite(menu.id) ? Icons.favorite : Icons.favorite_border , color: Colors.red,
                    )),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(menu.imageUrl, width: size.width * .6,),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: menu.japaneseName.split('').map((name) {
                        return Text(name, style: GoogleFonts.akayaTelivigala(color: Colors.black, fontSize: 45, fontWeight: FontWeight.bold),);
                      }).toList(),
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * .02,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(CupertinoIcons.star_fill, color: Colors.amber, size: 30,),
                        SizedBox(width: size.width * .03,),
                        Text("${menu.rating}", style: GoogleFonts.lato(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w700),),
                      ],
                    ),
                    SizedBox(height: size.height * .02,),
                    Column(
                      children: [
                        Row(
                          children: [
                            Text(menu.name, style: GoogleFonts.dmSerifDisplay(color: Colors.black, fontSize: 30, fontWeight: FontWeight.bold),),
                          ],
                        ),
                        SizedBox(height: size.height * .02,),
                        Row(
                          children: [
                            Text("Ingredients", style: GoogleFonts.lato(color: Colors.black, fontSize: 24, fontWeight: FontWeight.w700),),
                          ],
                        ),
                        SizedBox(height: size.height * .02,),
                        SizedBox(
                          height: size.height * .07,
                          child: ListView.builder(
                            itemCount:menu.ingredients.length,
                            shrinkWrap: true,
                            clipBehavior: Clip.none,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context , index){
                              final ingredients = menu.ingredients[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 0),
                                child: Card(
                                  elevation: 0,
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: ClipRRect(
                                    clipBehavior: Clip.antiAlias,
                                    borderRadius: BorderRadius.circular(20),
                                    child: AnimatedContainer(
                                      padding: EdgeInsets.all(10),
                                      width: size.width * .38,
                                      duration: Duration(seconds: 1),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Image.asset(ingredients.imageUrl ,width: size.width * .1,height: size.height * .1),
                                          Text(ingredients.name,style: GoogleFonts.lato(color: Colors.black,fontWeight: FontWeight.w700,fontSize: 14),),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        Row(
                          children: [
                            Text("Description", style: GoogleFonts.lato(color: Colors.black, fontSize: 23, fontWeight: FontWeight.w700),),
                          ],
                        ),
                        SizedBox(height: size.height * .02,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(menu.description, style: GoogleFonts.lato(color: Colors.black, fontSize: 13, fontWeight: FontWeight.w500,),),
                          ],
                        ),
                        SizedBox(height: size.height * .03,),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: size.height * .25,
        child: Container(
          width: size.width,
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 138, 60, 55),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Text("¥${totalPrice.toStringAsFixed(2)}", style: GoogleFonts.lato(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w700),),
                    Spacer(),
                    Container(decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey.withOpacity(.1)), child: IconButton(onPressed: () {
                      if (quantity > 1) {
                        setState(() {
                          quantity--;
                        });
                      }
                    }, icon: Icon(Icons.remove, color: Colors.white,))),
                    SizedBox(width: size.width * .04,),
                    Text(quantity.toStringAsFixed(0), style: GoogleFonts.lato(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),),
                    SizedBox(width: size.width * .04,),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(.1),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(onPressed: () {
                        setState(() {
                          quantity++;
                        });
                      }, icon: Icon(Icons.add, color: Colors.white,)),
                    ),
                  ],
                ),
                SizedBox(height: size.height * .02,),
                InkWell(
                  onTap: () {
                    Provider.of<CartProvider>(context , listen: false).addItem(
                      menu.id,
                      menu.imageUrl, menu.name , menu.price , quantity: quantity,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar( backgroundColor: Color.fromARGB(255, 138, 60, 55),content:
                        Text("Added to cart Successfully!"  , style:
                        GoogleFonts.lato(color: Colors.white , fontSize: 16,fontWeight: FontWeight.w700),)));
                    Navigator.pushReplacement(context, PageTransition(type: PageTransitionType.fade , child: BottomTabBar() , curve: Curves.easeInOut , duration: Duration(milliseconds: 500)));
                  },
                  child: AnimatedContainer(
                    duration: Duration(seconds: 3),
                    width: size.width * .8,
                    height: size.height * .08,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Color.fromARGB(100, 140, 94, 91),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Buy Now", style: GoogleFonts.lato(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),),
                        SizedBox(width: size.width * .04,),
                        Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 30,),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
