import 'package:flutter/material.dart';
import 'login.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}


class _SignupPageState extends State<SignupPage> {

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();


  bool hidePassword = true;



  @override
  void dispose() {

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();

  }





  bool isValidEmail(String email) {

    return RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(email);

  }





  void signUp() {


    String name =
        nameController.text.trim();

    String email =
        emailController.text.trim();

    String password =
        passwordController.text.trim();




    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:
          Text(
            "Please fill in all fields",
          ),

          backgroundColor:
          Colors.red,

        ),

      );


      return;

    }





    if (!isValidEmail(email)) {


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:
          Text(
            "Please enter a valid email",
          ),

          backgroundColor:
          Colors.red,

        ),

      );


      return;

    }






    if (password.length < 6) {


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:
          Text(
            "Password must be at least 6 characters",
          ),

          backgroundColor:
          Colors.red,

        ),

      );


      return;

    }







    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content:
        Text(
          "Account created successfully!",
        ),

        backgroundColor:
        Colors.green,

      ),

    );







    Future.delayed(

      const Duration(seconds:1),

      () {


        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (_) =>
            const LoginPage(),

          ),

        );


      },

    );



  }






  @override
  Widget build(BuildContext context) {

    return Scaffold(

      resizeToAvoidBottomInset:true,


      body:
      Container(

        width:
        double.infinity,


        height:
        double.infinity,



        decoration:
        const BoxDecoration(

          gradient:
          LinearGradient(

            colors:[

              Colors.black,

              Color(0xFF001F0F),

              Color(0xFF00C853),

            ],


            begin:
            Alignment.topCenter,


            end:
            Alignment.bottomCenter,


          ),

        ),






        child:
        SafeArea(

          child:
          SingleChildScrollView(

            child:
            ConstrainedBox(

              constraints:
              BoxConstraints(

                minHeight:
                MediaQuery.of(context)
                    .size
                    .height,

              ),



              child:
              Center(

                child:
                Padding(

                  padding:
                  const EdgeInsets.all(25),



                  child:
                  Column(

                    mainAxisAlignment:
                    MainAxisAlignment.center,



                    children:[




                      Container(

                        height:
                        100,


                        width:
                        100,


                        decoration:
                        BoxDecoration(

                          color:
                          Colors.greenAccent
                              .withOpacity(.15),


                          shape:
                          BoxShape.circle,

                        ),



                        child:
                        const Icon(

                          Icons.account_balance_wallet_rounded,

                          color:
                          Colors.greenAccent,


                          size:
                          60,

                        ),


                      ),





                      const SizedBox(height:20),





                      const Text(

                        "Create Account",

                        style:
                        TextStyle(

                          color:
                          Colors.white,


                          fontSize:
                          32,


                          fontWeight:
                          FontWeight.bold,


                        ),

                      ),





                      const SizedBox(height:10),





                      const Text(

                        "Track your money. Build your future.",

                        style:
                        TextStyle(

                          color:
                          Colors.white70,


                          fontSize:
                          16,

                        ),

                      ),





                      const SizedBox(height:40),






                      buildField(

                        controller:
                        nameController,


                        hint:
                        "Full Name",


                        icon:
                        Icons.person,


                      ),






                      const SizedBox(height:20),






                      buildField(

                        controller:
                        emailController,


                        hint:
                        "Email",


                        icon:
                        Icons.email,


                        keyboard:
                        TextInputType.emailAddress,

                      ),





                      const SizedBox(height:20),






                      TextField(

                        controller:
                        passwordController,


                        obscureText:
                        hidePassword,


                        style:
                        const TextStyle(

                          color:
                          Colors.white,

                        ),




                        decoration:
                        InputDecoration(

                          hintText:
                          "Password",


                          hintStyle:
                          const TextStyle(

                            color:
                            Colors.white54,

                          ),



                          prefixIcon:
                          const Icon(

                            Icons.lock,

                            color:
                            Colors.greenAccent,

                          ),



                          suffixIcon:
                          IconButton(

                            icon:
                            Icon(

                              hidePassword

                              ? Icons.visibility

                              : Icons.visibility_off,


                              color:
                              Colors.greenAccent,

                            ),


                            onPressed:(){

                              setState((){

                                hidePassword =
                                !hidePassword;

                              });


                            },

                          ),



                          filled:true,


                          fillColor:
                          Colors.black45,



                          border:
                          OutlineInputBorder(

                            borderRadius:
                            BorderRadius.circular(18),

                          ),

                        ),

                      ),







                      const SizedBox(height:35),






                      SizedBox(

                        width:
                        double.infinity,


                        height:
                        58,



                        child:
                        ElevatedButton(


                          onPressed:
                          signUp,



                          style:
                          ElevatedButton.styleFrom(

                            backgroundColor:
                            Colors.greenAccent,


                            foregroundColor:
                            Colors.black,



                            shape:
                            RoundedRectangleBorder(

                              borderRadius:
                              BorderRadius.circular(18),

                            ),

                          ),




                          child:
                          const Text(

                            "CREATE ACCOUNT",


                            style:
                            TextStyle(

                              fontSize:
                              18,


                              fontWeight:
                              FontWeight.bold,


                            ),

                          ),


                        ),

                      ),






                      const SizedBox(height:25),






                      TextButton(

                        onPressed:(){

                          Navigator.pop(context);

                        },


                        child:
                        const Text(

                          "Already have an account? Login",


                          style:
                          TextStyle(

                            color:
                            Colors.greenAccent,


                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),

                      ),




                    ],

                  ),

                ),

              ),

            ),

          ),

        ),

      ),

    );

  }






  Widget buildField({

    required TextEditingController controller,

    required String hint,

    required IconData icon,

    TextInputType keyboard =
        TextInputType.text,

  }) {


    return TextField(

      controller:
      controller,


      keyboardType:
      keyboard,


      style:
      const TextStyle(

        color:
        Colors.white,

      ),




      decoration:
      InputDecoration(


        hintText:
        hint,


        hintStyle:
        const TextStyle(

          color:
          Colors.white54,

        ),



        prefixIcon:
        Icon(

          icon,

          color:
          Colors.greenAccent,

        ),




        filled:
        true,



        fillColor:
        Colors.black45,



        border:
        OutlineInputBorder(

          borderRadius:
          BorderRadius.circular(18),

        ),

      ),

    );

  }


}