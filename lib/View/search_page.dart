import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:page_transition/page_transition.dart';
import 'package:sushi_app/Data/food_list.dart';
import 'package:sushi_app/Model/Menu.dart';
import 'package:sushi_app/View/Component/details_page.dart';
import 'package:sushi_app/View/Component/filter_page.dart';
import '../Model/food.dart';
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController searchController =  TextEditingController();
  List<Menu> displayFood = [];
  @override
  void initState() {
    super.initState();
    displayFood = foodList;
  }
  void searchFood(String query){
    final result = foodList.where((food){
      return food.name.toLowerCase().contains(query.toLowerCase());
    }).toList();
    setState(() {
      displayFood = result;
    });
  }
  @override
  Widget build(BuildContext context) {
     var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal:  30 , vertical: 70),
              child: TextFormField(
                onChanged: searchFood,
                controller: searchController,
                cursorColor: Colors.grey,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey.withOpacity(.15),
                  contentPadding: EdgeInsets.all(10),
                  hintText: "Search",
                  hintStyle: GoogleFonts.lato(color: Colors.grey ,fontSize: 16,fontWeight: FontWeight.w700),
                  prefixIcon: HugeIcon(icon: HugeIcons.strokeRoundedSearch01, color: Colors.black),
                  suffixIcon: IconButton(onPressed: (){
                    showFilterDialog(context);
                  },
                      icon: Icon(Icons.filter_alt,color: Colors.grey,)),
                ),
              ),
            ),
            Expanded(
              child: displayFood.isEmpty ? Center(
                child: Text("No Food Item Found" ,
                  style: GoogleFonts.lato(color: Colors.black ,fontSize: 19,fontWeight: FontWeight.w700),),
              ) :
               ListView.builder(
                 itemCount: displayFood.length,
                 itemBuilder: (context ,index){
                   final food = displayFood[index];
                   return ListTile(
                     contentPadding: EdgeInsets.symmetric(horizontal: 40 , vertical: 8),
                     leading: Image.asset(food.imageUrl , width: size.width * .1,height: size.height * .05,),
                     subtitle: Text(food.name , style:
                     GoogleFonts.lato(color: Colors.black,fontSize: 17,fontWeight: FontWeight.w500),),
                     trailing: Text("¥${food.price}", style:
                     GoogleFonts.lato(color: Colors.grey,fontSize: 14,fontWeight: FontWeight.w500),),
                     onTap: (){
                       Navigator.push(context,
                           PageTransition(type: PageTransitionType.fade , curve: Curves.easeInOut , child: DetailsPage(menu: food)));
                     },
                   );
                 },
               ),
            )
          ],
        ),
      ),
    );
  }
}
