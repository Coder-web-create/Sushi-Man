import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:sushi_app/Provider/cart_provider.dart';
import 'package:sushi_app/View/Component/bottom_tab_bar.dart';
import 'package:sushi_app/View/Component/google_maps_services.dart';
class PaymentSuccess extends StatefulWidget {
  const PaymentSuccess({super.key});

  @override
  State<PaymentSuccess> createState() => _PaymentSuccessState();
}

class _PaymentSuccessState extends State<PaymentSuccess> {
  @override
  void initState() {
    super.initState();
    Future.microtask((){
      Provider.of<CartProvider>(context ,listen: false).clearCart();
    });
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          Spacer(),
          Center(child: Lottie.asset("JSON/Success Check.json", width:size.width * .5 , repeat:false )),
          SizedBox(height: size.height * .01,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Your Order has been Placed Successfully",
                      style: GoogleFonts.lato(color: Colors.black , fontSize: 15,fontWeight: FontWeight.w700),)
                  ],
                ),
                SizedBox(height: size.height * .012,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("We are Initialize your request",
                      style: GoogleFonts.lato(color: Colors.black , fontSize: 12,fontWeight: FontWeight.w700),)
                  ],
                ),
              ],
            ),
          ),
          Spacer(),
          MaterialButton(
            elevation: 0,
            onPressed: (){
              Navigator.push(context,
                  PageTransition(type: PageTransitionType.fade , child: GoogleMapsServices(), curve: Curves.easeInOut));
            },
            minWidth: size.width * .76,
            height: size.height * .07,
            color: Colors.brown,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text("Track Order",
              style: GoogleFonts.lato(color: Colors.white ,fontSize: 18,fontWeight: FontWeight.w700),),
          ),
          SizedBox(height: size.height * .04,),
          GestureDetector(
            onTap: (){
              Navigator.pushReplacement(context,
                  PageTransition(type: PageTransitionType.fade ,curve: Curves.easeInOut , child: BottomTabBar()));
            },
            child: Center(
              child: Text("Back to Home", style:
              GoogleFonts.lato(color: Colors.black , fontSize: 15,fontWeight: FontWeight.w700),),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}
