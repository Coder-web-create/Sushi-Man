import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:sushi_app/Provider/cart_provider.dart';
import 'package:sushi_app/View/Component/payment_success.dart';
enum DeliveryMethod{standard , Express}
enum PaymentMethod{netBanking , card , cod}
Future<void> showPaymentPage(BuildContext context) async{
  var size = MediaQuery.of(context).size;
  final cart = Provider.of<CartProvider>(context, listen: false);
  showModalBottomSheet(
    context: context,
    isDismissible: false,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    builder: (BuildContext context){
      DeliveryMethod? selectDeliveryMethod;
      PaymentMethod? selectPaymentMethod;
      bool showPaymentOption = false;
      bool showDeliveryMethod = false;
      return StatefulBuilder(
        builder: (context , setState){
          return AnimatedContainer(
        duration: Duration(milliseconds: 400),
        padding: EdgeInsets.all(20),
        width: double.infinity,
        height: size.height * .7,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topRight: Radius.circular(30) , topLeft: Radius.circular(30)),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 10),
                child: Row(
                  children: [
                    Text("Checkout",style: GoogleFonts.lato(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w700),),
                    Spacer(),
                    IconButton(onPressed: (){
                      Navigator.pop(context);
                    }, icon: Icon(Icons.close , color: Colors.black,)),
                  ],
                ),
              ),
              Divider(color: Colors.grey.shade200,),
              SizedBox(height: size.height * .03,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 0),
                child: Column(
                  children: [
                    Row(
                      // mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Delivery",style: GoogleFonts.lato(color: Colors.grey,fontSize: 14,fontWeight: FontWeight.w700),),
                        Spacer(),
                        IconButton(onPressed: (){
                          setState((){
                            showDeliveryMethod = !showDeliveryMethod;
                          });
                        }, icon: Icon(Icons.delivery_dining, color: Colors.black,)),
                      ],
                    ),
                    if(showDeliveryMethod)...[
                      RadioListTile<DeliveryMethod>(
                        value: DeliveryMethod.Express,
                        groupValue: selectDeliveryMethod,
                        onChanged: (value){
                          setState((){
                            selectDeliveryMethod = value;
                          });
                        },
                        title: Row(
                          children: [
                            Text("Express Delivery", style:
                            GoogleFonts.lato(color: Colors.black ,fontSize: 14,fontWeight: FontWeight.w700),),
                          ],
                        ),
                      ),
                      RadioListTile<DeliveryMethod>(
                          value:DeliveryMethod.standard ,
                          groupValue: selectDeliveryMethod,
                          onChanged: (value){
                        setState((){
                          selectDeliveryMethod = value;
                        });
                          },
                        title: Row(
                          children: [
                            Text("Standard Delivery", style:
                            GoogleFonts.lato(color: Colors.black,fontSize: 14,fontWeight: FontWeight.w700),),
                          ],
                        ),
                      ),
                    ],
                    SizedBox(height: size.height * .01,),
                    Divider(color: Colors.grey.shade200,),
                    SizedBox(height: size.height * .01,),
                    Row(
                      children: [
                        Text("Payment",style: GoogleFonts.lato(color: Colors.grey,fontSize: 14,fontWeight: FontWeight.w700),),
                        Spacer(),
                        IconButton(onPressed: (){
                          setState((){
                            showPaymentOption = !showPaymentOption;
                          });
                        }, icon: Icon(Icons.payment,color: Colors.black,)),
                      ],
                    ),
                    if(showPaymentOption)...[
                      RadioListTile<PaymentMethod>(
                        contentPadding: EdgeInsets.all(10),
                        value: PaymentMethod.netBanking,
                        groupValue: selectPaymentMethod,
                        onChanged: (value){
                          setState((){
                            selectPaymentMethod = value;
                          });
                        },
                        title: Row(
                          children: [
                            Image.asset("assets/banking.png",width: size.width * .08 ,height: size.height * .06,),
                            SizedBox(width: size.width * .04,),
                            Text("Net Banking", style: GoogleFonts.lato(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w700),),
                          ],
                        ),
                      ),
                      RadioListTile<PaymentMethod>(
                        contentPadding: EdgeInsets.all(10),
                        value: PaymentMethod.card,
                        groupValue: selectPaymentMethod,
                        onChanged: (value){
                          setState((){
                            selectPaymentMethod = value;
                          });
                        },
                        title: Row(
                          children: [
                            Image.asset("assets/card.png", width: size.width * .08 , height: size.height * .05,),
                            SizedBox(width: size.width * .04,),
                            Text("Card", style: GoogleFonts.lato(color: Colors.black , fontSize: 15,fontWeight: FontWeight.w700),),
                          ],
                        ),
                      ),
                      RadioListTile<PaymentMethod>(
                        contentPadding: EdgeInsets.all(10),
                        value: PaymentMethod.cod,
                        groupValue: selectPaymentMethod,
                        onChanged: (value){
                          setState((){
                            selectPaymentMethod = value;
                          });
                        },
                        title: Row(
                          children: [
                            Image.asset("assets/cash-on-delivery.png", width: size.width * .07,height: size.height * .04,),
                            SizedBox(width: size.width * .04,),
                            Text("Cash On Delivery",style: GoogleFonts.lato(color: Colors.black ,fontSize: 15,fontWeight: FontWeight.w700),),
                          ],
                        ),
                      ),
                    ],
                    SizedBox(height: size.height * .01,),
                    Divider(color: Colors.grey.shade200,),
                    SizedBox(height: size.height * .01,),
                    Row(
                      children: [
                        Text("Discount",style: GoogleFonts.lato(color: Colors.grey ,fontSize: 14,fontWeight: FontWeight.w700),),
                        Spacer(),
                        Text("-¥${cart.calculateDiscount(cart.totalAmount).toStringAsFixed(2)}",style: GoogleFonts.lato(color: Colors.red , fontSize: 14,fontWeight: FontWeight.w400),),
                      ],
                    ),
                    SizedBox(height: size.height * .01,),
                    Divider(color: Colors.grey.shade200,),
                    SizedBox(height: size.height * .01,),
                    Row(
                      children: [
                        Text("Total Cost",style: GoogleFonts.lato(color: Colors.grey , fontSize: 14,fontWeight: FontWeight.w700),),
                        Spacer(),
                        Text("¥${cart.totalAmount.toStringAsFixed(2)}",style: GoogleFonts.lato(color: Colors.black ,fontSize: 14,fontWeight: FontWeight.w700),),
                      ],
                    ),
                    SizedBox(height: size.height * .03,),
                    Row(
                      children: [
                        Text("By Placing the Order you are accepting our terms\nand Condition",style: GoogleFonts.lato(color: Colors.black , fontSize: 10,fontWeight: FontWeight.w500),),
                      ],
                    ),
                    SizedBox(height: size.height * .07,),
                  ],
                ),
              ),
              SizedBox(height: size.height * .04,),
              MaterialButton(
                elevation: 0,
                onPressed: (){
                  Navigator.push(context,PageTransition(type: PageTransitionType.bottomToTop,
                      child:PaymentSuccess() , curve: Curves.easeInOut));
                },
                color: Colors.brown,
                minWidth: size.width * .7,
                height: size.height * .06,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text("Place Order",style: GoogleFonts.lato(color: Colors.white ,fontSize: 17,fontWeight: FontWeight.w700),),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
    }
    );
}
