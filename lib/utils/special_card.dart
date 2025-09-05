import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:sushi_app/Data/special_list.dart';
import 'package:sushi_app/View/Component/details_page.dart';
class SpecialCard extends StatefulWidget {
  const SpecialCard({super.key});

  @override
  State<SpecialCard> createState() => _SpecialCardState();
}

class _SpecialCardState extends State<SpecialCard> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height * .35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: specialList.length,
        itemBuilder: (context , index){
          final item = specialList[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25 , vertical: 10),
            child: Card(
              elevation: 3,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: EdgeInsets.all(10),
                  width: size.width * .4,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Image.asset(item.imageUrl, width: size.width * .25,height: size.height * .15,),
                      SizedBox(height: size.height * .01,),
                      Row(
                        children: [
                          Text(item.name,style: GoogleFonts.lato(color: Colors.black,fontSize: 14),),
                          Spacer(),
                          Icon(Icons.star, color: Colors.amber,),
                          Text("${item.rating}", style: GoogleFonts.lato(color: Colors.black,fontSize: 14,fontWeight: FontWeight.w500),),
                        ],
                      ),
                      SizedBox(height: size.height * .01,),
                      Row(
                        children: [
                          Text("¥${item.price.toStringAsFixed(2)}",style: GoogleFonts.lato(color: Colors.black,fontSize: 12,fontWeight: FontWeight.w500),),
                        ],
                      ),
                      SizedBox(height: size.height * .01,),
                      MaterialButton(
                        elevation: 0,
                        onPressed: (){
                          Navigator.push(context, PageTransition(type: PageTransitionType.fade , child: DetailsPage(menu: specialList[index]), curve: Curves.easeInOut,));
                        },
                        minWidth: size.width * .21,
                        height: size.height * .04,
                        color: Color.fromARGB(200, 140, 94, 91),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.shopping_cart_outlined, color: Colors.white,),
                            Text("Add to Cart", style: GoogleFonts.lato(color: Colors.white),),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
