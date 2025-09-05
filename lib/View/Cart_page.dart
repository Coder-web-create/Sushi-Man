import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:sushi_app/Provider/cart_provider.dart';
import 'package:sushi_app/View/Component/payment_page.dart';
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  Future<void> showSheet(CartProvider cart) async{
    var size =  MediaQuery.of(context).size;
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      enableDrag: true,
      backgroundColor: Colors.white,
      builder: (BuildContext  context){
        return  Container(
            padding: EdgeInsets.all(10),
            width: double.infinity,
            height: MediaQuery.of(context).size.height * .9,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20) , topRight: Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text("Order Summary", style: GoogleFonts.lato(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 18),),
                    Spacer(),
                    IconButton(
                        onPressed: (){
                          showPaymentPage(context);
                    }, icon: HugeIcon(icon: HugeIcons.strokeRoundedPayment02, color: Colors.black)),
                  ],
                ),
                Divider(),
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.item.length,
                    itemBuilder: (context , index){
                      final item = cart.item[index];
                      final priceForItem = item.price * item.quantity;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20 , vertical: 10),
                        child: Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          color: Colors.white,
                          child: Container(
                            width:double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Image.asset(item.imageUrl , width:size.width * .13,height: size.height * .07,),
                                    SizedBox(width: size.width * .04,),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(item.name,style: GoogleFonts.lato(color: Colors.black ,fontSize: 15,fontWeight: FontWeight.w500),),
                                        Text("price : ¥${item.price.toStringAsFixed(2)}",style: GoogleFonts.lato(color: Colors.black ,fontSize: 14,fontWeight: FontWeight.w400),),
                                      ],
                                    ),
                                    Spacer(),
                                    Text("¥${priceForItem.toStringAsFixed(2)}"),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Divider(),
                SizedBox(height: size.height * .03,),
                Row(
                  children: [
                    Text("Total :",style: GoogleFonts.lato(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w700),),
                    Spacer(),
                    Text("¥${cart.totalAmount}",style: GoogleFonts.lato(color: Colors.black ,fontSize: 18,fontWeight: FontWeight.w700),),
                  ],
                ),
                SizedBox(height: size.height * .01,),
                Row(
                  children: [
                    Text("Discount :",style: GoogleFonts.lato(color: Colors.black , fontSize: 15,fontWeight: FontWeight.w700),),
                    Spacer(),
                    Text("-¥${cart.calculateDiscount(cart.totalAmount).toStringAsFixed(2)}",style: GoogleFonts.lato(color: Colors.red,fontSize: 15,fontWeight: FontWeight.w700),),
                  ],
                ),
                Divider(),
                SizedBox(height: size.height * .05,),
                Row(
                  children: [
                    Text("Grand Total :",style: GoogleFonts.lato(color: Colors.black ,fontSize: 20,fontWeight: FontWeight.w700),),
                    Spacer(),
                    Text("¥${(cart.totalAmount -  cart.calculateDiscount(cart.totalAmount)).toStringAsFixed(2)}",style: GoogleFonts.lato(color: Colors.black ,fontSize: 25,fontWeight: FontWeight.w800),),
                  ],
                ),
                SizedBox(height: size.height * .04 ,),

              ],
            ),
        );
      }
    );
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Consumer<CartProvider>(
      builder: (context , cart , child){
        return cart.item.isEmpty ? Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset("JSON/Empty box.json" , repeat: true),
                Text("Your Cart is Empty", style: GoogleFonts.lato(color: Colors.black ,fontSize: 16,fontWeight: FontWeight.w500),),
              ],
            ),
          ),
        ) : Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 30),
                  child: Row(
                    children: [
                      Text("Cart", style:
                      GoogleFonts.lato(color: Colors.black ,fontSize: 23,fontWeight: FontWeight.w700),),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.item.length,
                    scrollDirection: Axis.vertical,
                    padding: EdgeInsets.all(20),
                    itemBuilder: (context , index){
                      final item = cart.item[index];
                      return Card(
                        elevation: 0,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          title: Row(
                            children: [
                              Image.asset(item.imageUrl , width: size.width * .08 , height: size.height * .06,),
                              SizedBox(width: size.width * .03,),
                              Expanded(child: Text(item.name , style: GoogleFonts.lato(color: Colors.black ,fontSize: 15,fontWeight: FontWeight.w500),overflow: TextOverflow.ellipsis,)),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                backgroundColor: Color.fromARGB(255, 138, 60, 55),
                                radius: 20,
                                child: GestureDetector(
                                  onTap: (){
                                    cart.decrementQuantity(item.id);
                                  },
                                  child: Icon(Icons.remove , color: Colors.white,),
                                ),
                              ),
                              SizedBox(width: size.width * .04,),
                              Text("${item.quantity}",style:
                              GoogleFonts.lato(color: Colors.black ,fontSize: 13,fontWeight: FontWeight.w700),),
                              SizedBox(width: size.width * .04,),
                              CircleAvatar(
                                backgroundColor: Color.fromARGB(255, 138, 60, 55),
                                radius: 20,
                                child: GestureDetector(
                                  onTap: (){
                                    cart.incrementQuantity(item.id);
                                  },
                                  child: Icon(Icons.add,color: Colors.white,),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
          bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0 , vertical: 0),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(20) , topLeft: Radius.circular(20)),
                  color: Color.fromARGB(255, 138, 60, 55),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10 , vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total Price :", style:
                          GoogleFonts.lato(color: Colors.white,fontWeight: FontWeight.w800,fontSize: 24),),
                          Text("¥${cart.totalAmount}",style:
                          GoogleFonts.lato(color: Colors.white , fontSize: 23,fontWeight: FontWeight.w800),)
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0 , vertical: 20),
                      child: MaterialButton(
                        onPressed: () async{
                          showSheet(cart);
                        },
                        minWidth: size.width * .5,
                        height: size.height * .07,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.shopping_cart , color: Colors.black,),
                            SizedBox(width: size.width * .04,),
                            Text("Check Out",style: GoogleFonts.lato(color: Colors.black ,fontSize: 15,fontWeight: FontWeight.w800),)
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
        );
      },
    );
  }
}
