import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:sushi_app/Data/moreCategory_lsit.dart';
import 'package:sushi_app/View/home_page.dart';
class MoreCategory extends StatefulWidget {
  const MoreCategory({super.key});

  @override
  State<MoreCategory> createState() => _MoreCategoryState();
}

class _MoreCategoryState extends State<MoreCategory> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20 ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment:MainAxisAlignment.start,
                  children: [
                    IconButton(onPressed: (){
                      Navigator.pushReplacement(context, PageTransition(type: PageTransitionType.fade ,child: HomePage()));
                    }, icon: Icon(CupertinoIcons.arrow_left , color: Colors.black,)),
                    SizedBox(width: size.width * .03,),
                    Text("Categories", style: GoogleFonts.lato(color: Colors.black , fontSize: 20 ,fontWeight: FontWeight.w700),),
                  ],
                ),
                SizedBox(height: size.height * .01,),
                GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: moreCategoryList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2 , mainAxisSpacing: 5 ,crossAxisSpacing: 0 , childAspectRatio: 2 /2.4),
                    itemBuilder: (context , index){
                    final category = moreCategoryList[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: InkWell(
                            onTap: (){},
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              color: Colors.grey,
                              child: AnimatedContainer(
                                duration: Duration(seconds: 3),
                                width: size.width * .9,
                                height: size.height * .4,
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 138, 60, 55),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(category.imageUrl ,width: size.width * .4, height: size.height * .1,),
                                    SizedBox(height: size.height * .03,),
                                    Text(category.name , style: GoogleFonts.lato(color: Colors.white ,fontSize: 13 ,fontWeight: FontWeight.w700),),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                    },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
