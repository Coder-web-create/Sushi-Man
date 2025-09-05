import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:sushi_app/Provider/favorite_provider.dart';
import 'package:sushi_app/View/home_page.dart';
class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Consumer<FavoriteProvider>(
      builder: (context , favorite , child){
        return favorite.item.isEmpty ? Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Text("Favorite Page is Empty", style: GoogleFonts.lato(color: Colors.black ,fontSize: 20 , fontWeight: FontWeight.w800),),
          ),
        ) :  Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal:  30 , vertical: 50),
                child:Row(
                  children: [
                    Text("Favorite",style: GoogleFonts.lato(color: Colors.black , fontSize: 20,fontWeight: FontWeight.w800),),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(20),
                  itemCount: favorite.item.length,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context , index){
                    final item = favorite.item[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20 , vertical: 10),
                      child: Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Image.asset(item.imageUrl,width: size.width * .12,height: size.height * .08,),
                              SizedBox(width: size.width * .07),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name),
                                  Text("¥${item.price.toStringAsFixed(2)}",style: GoogleFonts.lato(color: Colors.black ,fontSize: 10 ,fontWeight: FontWeight.w500),),
                                ],
                              ),
                              Spacer(),
                              IconButton(onPressed: (){
                                favorite.toggleFavorite(item);
                              }, icon: Icon(Icons.delete , color: Colors.black,)),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
