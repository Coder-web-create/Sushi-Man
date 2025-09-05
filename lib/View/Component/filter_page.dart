import 'package:flutter/material.dart';
Future<void> showFilterDialog(BuildContext context) async{
   var size = MediaQuery.of(context).size;
   showModalBottomSheet(
       context: context,
       isScrollControlled: true,
       isDismissible: false,
       builder: (context){
      return StatefulBuilder(builder: (context , setState){
         return AnimatedContainer(
            duration: Duration(milliseconds: 500),
            width: double.infinity,
            height: size.height * .6,
            decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            child: Column(
               children: [],
            ),
         );
      });
   });
}
