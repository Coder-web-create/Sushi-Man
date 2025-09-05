import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sushi_app/Data/category_list.dart';
class CategoryCard extends StatefulWidget {
  const CategoryCard({super.key});

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SizedBox(
        height: size.height * .1,
        child: ListView.builder(
          itemCount: categoryList.length,
          shrinkWrap: true,
          clipBehavior: Clip.none,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context , index){
            final category = categoryList[index];
            return GestureDetector(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: Card(
                  elevation: 1,
                  color:Colors.white,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: AnimatedContainer(
                      width: size.width * .436,
                      margin: EdgeInsets.only(left:  5 , right: 5),
                      padding: EdgeInsets.all(15),
                      duration: Duration(seconds: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(category.imageUrl , width: size.width * .1, height: size.height * .05,),
                              SizedBox(width: size.width * .04,),
                              Text(category.title ,style:
                              GoogleFonts.lato(color: Colors.black ,fontSize: 13 , fontWeight: FontWeight.w700),),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ) ,
            );
          },
        ),
    );
  }
}
