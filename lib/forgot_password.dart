import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {

  final TextEditingController emailController =
      TextEditingController();


  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }



  void resetPassword() {

    if (emailController.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text("Please enter your email."),
          backgroundColor: Colors.red,
        ),

      );

      return;
    }



    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text(
          "A password reset link has been sent to ${emailController.text}",
        ),

        backgroundColor: Colors.green,

      ),

    );



    Future.delayed(

      const Duration(seconds: 2),

      () {

        Navigator.pop(context);

      },

    );

  }





  @override
  Widget build(BuildContext context) {

    return Scaffold(

      resizeToAvoidBottomInset: true,


      body: Container(

        width: double.infinity,

        height: double.infinity,


        decoration: const BoxDecoration(

          gradient: LinearGradient(

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

            colors: [

              Colors.black,

              Color(0xFF001F0F),

              Color(0xFF00C853),

            ],

          ),

        ),



        child: SafeArea(

          child: LayoutBuilder(

            builder: (context, constraints) {


              return SingleChildScrollView(

                child: ConstrainedBox(

                  constraints: BoxConstraints(

                    minHeight: constraints.maxHeight,

                  ),



                  child: IntrinsicHeight(

                    child: Padding(

                      padding:
                      const EdgeInsets.all(25),



                      child: Column(

                        mainAxisAlignment:
                        MainAxisAlignment.center,



                        children: [



                          Container(

                            height: 100,

                            width: 100,


                            decoration: BoxDecoration(

                              color:
                              Colors.greenAccent
                                  .withOpacity(0.15),

                              shape:
                              BoxShape.circle,

                            ),


                            child: const Icon(

                              Icons.lock_reset,

                              size: 55,

                              color:
                              Colors.greenAccent,

                            ),

                          ),





                          const SizedBox(height: 25),





                          const Text(

                            "Forgot Password",

                            style: TextStyle(

                              color:
                              Colors.white,

                              fontSize:
                              30,

                              fontWeight:
                              FontWeight.bold,

                            ),

                          ),





                          const SizedBox(height: 12),





                          const Text(

                            "Enter your email address and we'll send you a password reset link.",

                            textAlign:
                            TextAlign.center,


                            style: TextStyle(

                              color:
                              Colors.white70,

                              fontSize:
                              16,

                            ),

                          ),





                          const SizedBox(height: 40),





                          TextField(

                            controller:
                            emailController,


                            keyboardType:
                            TextInputType.emailAddress,


                            style:
                            const TextStyle(

                              color:
                              Colors.white,

                            ),



                            decoration:
                            InputDecoration(

                              hintText:
                              "Email",


                              hintStyle:
                              const TextStyle(

                                color:
                                Colors.white54,

                              ),



                              prefixIcon:
                              const Icon(

                                Icons.email,

                                color:
                                Colors.greenAccent,

                              ),



                              filled:
                              true,


                              fillColor:
                              Colors.black45,



                              enabledBorder:
                              OutlineInputBorder(

                                borderRadius:
                                BorderRadius.circular(18),


                                borderSide:
                                const BorderSide(

                                  color:
                                  Colors.greenAccent,

                                ),

                              ),



                              focusedBorder:
                              OutlineInputBorder(

                                borderRadius:
                                BorderRadius.circular(18),


                                borderSide:
                                const BorderSide(

                                  color:
                                  Colors.greenAccent,

                                  width:
                                  2,

                                ),

                              ),

                            ),

                          ),





                          const SizedBox(height: 30),





                          SizedBox(

                            width:
                            double.infinity,


                            height:
                            58,



                            child:
                            ElevatedButton(

                              onPressed:
                              resetPassword,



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

                                "SEND RESET LINK",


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





                          const SizedBox(height: 20),





                          TextButton.icon(

                            onPressed: () {

                              Navigator.pop(context);

                            },



                            icon:
                            const Icon(

                              Icons.arrow_back,

                              color:
                              Colors.greenAccent,

                            ),



                            label:
                            const Text(

                              "Back to Login",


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

              );


            },

          ),

        ),

      ),

    );

  }

}