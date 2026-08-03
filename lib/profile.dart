import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'theme_provider.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}



class _ProfilePageState extends State<ProfilePage> {


  String userName = "New User";
  String userEmail = "No email added";

  String balance = "\$0.00";
  String savings = "\$0.00";


  File? profileImage;


  bool notifications = true;


  final ImagePicker picker = ImagePicker();



  Future<void> pickImage() async {

    final XFile? image =
    await picker.pickImage(
      source: ImageSource.gallery,
    );


    if(image != null){

      setState((){

        profileImage =
            File(image.path);

      });

    }

  }





  void editName(){

    final controller =
    TextEditingController(
      text: userName == "New User"
          ? ""
          : userName,
    );


    showDialog(

      context: context,

      builder:(context){

        return AlertDialog(

          title:
          const Text(
            "Change Name",
          ),


          content:
          TextField(

            controller: controller,

            decoration:
            const InputDecoration(
              hintText:
              "Enter your name",
            ),

          ),


          actions:[

            TextButton(

              onPressed:(){

                Navigator.pop(context);

              },

              child:
              const Text(
                "Cancel",
              ),

            ),


            ElevatedButton(

              onPressed:(){

                setState((){

                  userName =
                  controller.text.isEmpty
                      ? "New User"
                      : controller.text;

                });


                Navigator.pop(context);

              },

              child:
              const Text(
                "Save",
              ),

            )

          ],

        );

      },

    );

  }





  void editEmail(){


    final controller =
    TextEditingController(
      text:userEmail ==
          "No email added"
          ? ""
          : userEmail,
    );



    showDialog(

      context: context,

      builder:(context){

        return AlertDialog(

          title:
          const Text(
            "Change Email",
          ),


          content:
          TextField(

            controller:
            controller,


            decoration:
            const InputDecoration(

              hintText:
              "Enter email",

            ),

          ),



          actions:[


            ElevatedButton(

              onPressed:(){

                setState((){

                  userEmail =
                  controller.text.isEmpty
                      ? "No email added"
                      : controller.text;

                });


                Navigator.pop(context);

              },


              child:
              const Text(
                "Save",
              ),

            )


          ],


        );

      },

    );

  }





  @override
  Widget build(BuildContext context) {


    final theme =
    Provider.of<ThemeProvider>(context);



    return Scaffold(

      body:
      SafeArea(

        child:
        SingleChildScrollView(

          padding:
          const EdgeInsets.all(20),


          child:
          Column(

            children:[



              const SizedBox(height:20),




              GestureDetector(

                onTap:
                pickImage,


                child:
                CircleAvatar(

                  radius:60,


                  backgroundColor:
                  Colors.greenAccent,


                  backgroundImage:
                  profileImage != null

                      ? FileImage(profileImage!)

                      : null,


                  child:
                  profileImage == null

                      ?
                  const Icon(

                    Icons.person,

                    size:70,

                    color:Colors.black,

                  )

                      :
                  null,

                ),

              ),




              const SizedBox(height:20),





              Text(

                userName,

                style:
                const TextStyle(

                  fontSize:28,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),




              const SizedBox(height:5),




              Text(

                userEmail,

                style:
                const TextStyle(

                  fontSize:16,

                ),

              ),





              const SizedBox(height:30),





              Row(

                children:[


                  Expanded(

                    child:
                    statCard(

                      "Balance",

                      balance,

                      Icons.wallet,

                    ),

                  ),



                  const SizedBox(width:15),



                  Expanded(

                    child:
                    statCard(

                      "Savings",

                      savings,

                      Icons.savings,

                    ),

                  ),

                ],

              ),





              const SizedBox(height:30),





              profileTile(

                Icons.person,

                "Change Name",

                editName,

              ),



              profileTile(

                Icons.email,

                "Change Email",

                editEmail,

              ),





              SwitchListTile(

                title:
                const Text(
                  "Notifications",
                ),


                value:
                notifications,


                onChanged:(value){

                  setState((){

                    notifications=value;

                  });

                },

              ),






              SwitchListTile(

                title:
                const Text(
                  "Dark Mode",
                ),



                value:
                theme.isDark,



                activeColor:
                Colors.greenAccent,



                onChanged:(value){

                  theme.toggleTheme(value);

                },

              ),





              const SizedBox(height:30),





              SizedBox(

                width:
                double.infinity,

                height:
                55,


                child:
                ElevatedButton.icon(

                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    Colors.redAccent,

                    foregroundColor:
                    Colors.white,

                  ),



                  onPressed:(){

                    Navigator.pushNamedAndRemoveUntil(

                      context,

                      "/",

                      (route)=>false,

                    );

                  },


                  icon:
                  const Icon(
                    Icons.logout,
                  ),


                  label:
                  const Text(
                    "LOG OUT",
                  ),

                ),

              ),





              const SizedBox(height:20),



              const Text(
                "ExpenseFlow v1.0.0",
              )

            ],

          ),

        ),

      ),

    );

  }






  Widget statCard(

      String title,

      String value,

      IconData icon,

      ){

    return Container(

      padding:
      const EdgeInsets.all(18),


      decoration:
      BoxDecoration(

        color:
        Colors.grey.shade900,

        borderRadius:
        BorderRadius.circular(18),

      ),


      child:
      Column(

        children:[


          Icon(

            icon,

            color:
            Colors.greenAccent,

          ),


          const SizedBox(height:10),


          Text(title),


          Text(

            value,

            style:
            const TextStyle(

              color:
              Colors.greenAccent,

              fontSize:22,

              fontWeight:
              FontWeight.bold,

            ),

          )

        ],

      ),

    );

  }






  Widget profileTile(

      IconData icon,

      String title,

      VoidCallback action,

      ){

    return Card(

      child:
      ListTile(

        leading:
        Icon(
          icon,
          color:
          Colors.greenAccent,
        ),


        title:
        Text(title),


        trailing:
        const Icon(
          Icons.arrow_forward_ios,
        ),


        onTap:
        action,

      ),

    );

  }


}