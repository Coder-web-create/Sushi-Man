import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:sushi_app/View/Component/bottom_tab_bar.dart';
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var keyBoard = MediaQuery.of(context).viewInsets;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 138, 60, 55),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("SUSHI MAN ",style: GoogleFonts.dmSerifDisplay(color: Colors.white , fontSize: 30 , fontWeight: FontWeight.w500),),
                ],
              ),
            ),
            SizedBox(height: size.height * .03,),

            Image.asset("assets/sushi.png" , width: size.width * .8 , height: size.height * .34,),
            SizedBox(height: size.height * .07,),
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 20 , vertical: 5),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("THE TASTE OF \nJAPANESE  FOOD",style: GoogleFonts.dmSerifDisplay(color: Colors.white ,fontSize: 39 ,fontWeight: FontWeight.bold),),
                    ],
                  ),
                  SizedBox(height: size.height * .02,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Feel the taste of most popular Japanese \nfood anywhere at anytime",
                        style: GoogleFonts.amiko(color: Colors.white , fontSize: 15,fontWeight: FontWeight.w200),),
                    ],
                  ),
                  SizedBox(height: size.height * .04,),
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context,PageTransition(type: PageTransitionType.fade , child:BottomTabBar(),  duration: Duration(milliseconds: 500), curve: Curves.easeInOut));
                    },
                    child: Container(
                      width: size.width * .8,
                      height: size.height * .07,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(100, 140, 94, 91),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Get Started" , style: GoogleFonts.lato(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w700 ),),
                          SizedBox(width: size.width * .04,),
                          Icon(Icons.arrow_forward_ios_rounded , color: Colors.white, size: 30,),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
