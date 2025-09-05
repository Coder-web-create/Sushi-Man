import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    var size  = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(.1),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Profile",style: GoogleFonts.lato(color: Colors.black , fontSize: 28,fontWeight: FontWeight.w500),),
                  IconButton(onPressed: (){}, icon: Icon(Icons.login_outlined,color: Colors.black,)),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 10),
              child: Row(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(80),
                    ),
                    elevation: 20,
                    color: Colors.white,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(80),
                      child: CircleAvatar(
                      radius: 80,
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: size.width * .04,),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("User",style: GoogleFonts.lato(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w500),),
                              Text("9876536723",style: GoogleFonts.lato(color: Colors.grey ,fontSize: 14,fontWeight: FontWeight.w500),),
                              SizedBox(height: size.height * .03,),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                      MaterialButton(
                        onPressed: (){},
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide(color: Colors.brown ,width: 2),
                        ),
                        child: Text("Edit",style: GoogleFonts.lato(color: Colors.brown,fontSize: 17,fontWeight: FontWeight.w500),),
                      ),

                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: size.height * .04,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text("Account",style: GoogleFonts.lato(color: Colors.black,fontSize: 19,fontWeight: FontWeight.w500),),
                    ],
                  ),
                  SizedBox(height: size.height * .04,),
                  SizedBox(
                    height: size.height * .35,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation:7,
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: size.height * .06,),
                            GestureDetector(
                              child: Row(
                                children: [
                                ],
                              ),
                            ),
                            SizedBox(height: size.height * .02,),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Divider(),
                            ),
                            SizedBox(height: size.height * .03,),
                            GestureDetector(
                              child: Row(
                                children: [

                                ],
                              ),
                            ),
                            SizedBox(height: size.height * .02,),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Divider(),
                            ),
                            SizedBox(height: size.height * .03,),
                            GestureDetector(
                              child: Row(
                                children: [

                                ],
                              ),
                            ),
                            SizedBox(height: size.height * .02,),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Divider(),
                            ),
                            SizedBox(height: size.height * .03,),
                            GestureDetector(
                              child: Row(
                                children: [

                                ],
                              ),
                            ),
                            SizedBox(height: size.height * .02,),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Divider(),
                            ),
                            SizedBox(height: size.height * .03,),

                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
