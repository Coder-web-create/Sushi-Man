import 'package:flutter/material.dart';
class DesertsCard extends StatefulWidget {
  const DesertsCard({super.key});

  @override
  State<DesertsCard> createState() => _DesertsCardState();
}

class _DesertsCardState extends State<DesertsCard> {
  @override
  Widget build(BuildContext context) {
    var size  = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height * .25,
      child: ListView.builder(
        itemCount: 3,
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context , index){
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 10),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              color: Colors.white,
              child: ClipRRect(
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(15),
                child: AnimatedContainer(
                  width: size.width * .3,
                  margin: EdgeInsets.only(left:  10 , right: 0),
                  padding: EdgeInsets.all(10),
                  duration: Duration(seconds: 2),
                  child: Column(
                    children: [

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
