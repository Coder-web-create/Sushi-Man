import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:sushi_app/Data/food_list.dart';
import 'package:sushi_app/View/Cart_page.dart';
import 'package:sushi_app/View/Component/details_page.dart';
import 'package:sushi_app/utils/category_card.dart';
import 'package:sushi_app/utils/deserts_card.dart';
import 'package:sushi_app/utils/more_category.dart';
import 'package:sushi_app/utils/special_card.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey[200]!,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading:Builder(
          builder: (context){
            return IconButton(onPressed: () async {
              Scaffold.of(context).openDrawer();
            }, icon: Icon(Icons.menu , color: Colors.black,));
          },
        ),
        title:Row(
          children: [
            Text("Tokyo",style: GoogleFonts.lato(color: Colors.black ,
                fontSize: 16,fontWeight: FontWeight.w700),),
            Spacer(),
            IconButton(onPressed: () async{
              Navigator.push(context, PageTransition(type: PageTransitionType.fade , child: CartPage(),
                  duration: Duration(milliseconds: 300) , curve: Curves.easeInOut));
            }, icon: Icon(CupertinoIcons.bag)),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: size.width,
                height: size.height * .2,
                margin: EdgeInsets.symmetric(horizontal: 30 , vertical: 30),
                padding: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 138, 60, 55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20 , vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Get 20% Promo", style:GoogleFonts.diphylleia(color: Colors.white , fontSize: 20,fontWeight: FontWeight.w700),),
                          SizedBox(height: size.height * .03,),
                          GestureDetector(
                            onTap: (){},
                            child: Container(
                              width: size.width * .35,
                              height: size.height * .065,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color.fromARGB(100, 140, 94, 91),
                              ),
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [
                                   Text("Redeem", style: GoogleFonts.lato(color: Colors.white , fontSize: 15,fontWeight: FontWeight.w700),),
                                   SizedBox(width: size.width * .03,),
                                   Icon(Icons.arrow_forward_ios_rounded, color: Colors.white,size: 20,),
                                 ],
                               ),
                            ),
                          ),
                        ],
                      ),
                      Image.asset("assets/food.png",width: size.width * .25,),
                    ],
                  ),
                ),
              ),
              SizedBox(height: size.height * .01,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 20),
                child:Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Category",style: GoogleFonts.lato(color: Colors.black , fontSize: 25, fontWeight: FontWeight.w700),),
                        InkWell(
                          onTap : (){
                            Navigator.pushReplacement(context, PageTransition(type: PageTransitionType.fade , child: MoreCategory(), duration: Duration(milliseconds: 300), curve: Curves.easeInOut));
                          } ,
                            child: Text("more", style: GoogleFonts.lato(color: Colors.grey , fontSize: 17,fontWeight: FontWeight.w700),),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * .04,),
                    CategoryCard(),
                  ],
                ),
              ),
              SizedBox(height: size.height * .01,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Food Menu",style: GoogleFonts.lato(color: Colors.black ,fontSize: 27,fontWeight: FontWeight.w700),),
                  ],
                ),
              ),
              SizedBox(height: size.height * .02,),
              SizedBox(
                height: size.height * .39,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: foodList.length,
                  shrinkWrap: true,
                  clipBehavior: Clip.none,
                  itemBuilder: (context , index){
                    final food = foodList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        elevation: 10,
                        shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(20),
                        ),
                        margin: EdgeInsets.only(left: 30 , right: 2),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: AnimatedContainer(
                            duration: Duration(seconds: 2),
                            padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 30),
                            width: size.width * .5,
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(food.imageUrl, width: size.width * .4,),
                                SizedBox(height: size.height * .02,),
                                Row(
                                  children: [
                                    Text(food.name,style: GoogleFonts.lato(color: Colors.black , fontSize: 13,fontWeight: FontWeight.w700),),
                                    Spacer(),
                                    Icon(Icons.star , color: Colors.amber,),
                                    Text("${food.rating}"),
                                  ],
                                ),
                                SizedBox(height: size.height * .02,),
                                Row(
                                  children: [
                                    Text("¥${food.price}",style: GoogleFonts.lato(color: Colors.black ,fontSize: 15,fontWeight: FontWeight.w700),),
                                  ],
                                ),
                                SizedBox(height: size.height * .01,),
                                MaterialButton(
                                  elevation: 0,
                                  color: Color.fromARGB(200, 140, 94, 91),
                                  minWidth: size.width * .3,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  onPressed: (){
                                    Navigator.push(context, PageTransition(type: PageTransitionType.fade , child: DetailsPage(menu:foodList[index],),
                                        curve: Curves.easeInOut ,duration: Duration(milliseconds: 500)));
                                  },
                                  child:Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.cart , color: Colors.white,),
                                      SizedBox(width: size.width * .03,),
                                      Text("Add to Cart",style: GoogleFonts.lato(color: Colors.white , fontSize: 11,fontWeight: FontWeight.w700),),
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
              ),
              SizedBox(height: size.height * .03,),
              SizedBox(height: size.height * .04,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("Today's Special",style: GoogleFonts.lato(color: Colors.black,fontSize: 20 ,fontWeight: FontWeight.w800),),
                  ],
                ),
              ),
              SpecialCard(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 30),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("Deserts",style: GoogleFonts.lato(color: Colors.black ,fontSize: 20,fontWeight: FontWeight.w700),),
                      ],
                    ),
                    SizedBox(height: size.height * .02,),
                    DesertsCard(),
                    SizedBox(height: size.height * .04,),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
