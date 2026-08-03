import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'login.dart';
import 'signup.dart';
import 'home.dart';
import 'transactions.dart';
import 'reports.dart';
import 'profile.dart';

import 'theme.dart';
import 'theme_provider.dart';



void main() {

  WidgetsFlutterBinding.ensureInitialized();


  runApp(

    ChangeNotifierProvider(

      create: (_) => ThemeProvider(),

      child: const ExpenseFlow(),

    ),

  );

}





class ExpenseFlow extends StatelessWidget {

  const ExpenseFlow({super.key});



  @override
  Widget build(BuildContext context) {


    return Consumer<ThemeProvider>(

      builder: (context, theme, child) {


        return MaterialApp(

          debugShowCheckedModeBanner: false,


          title: 'ExpenseFlow',



          // LIGHT MODE
          theme: AppTheme.lightTheme,



          // DARK MODE
          darkTheme: AppTheme.darkTheme,



          // Uses your Profile switch
          themeMode: theme.themeMode,



          initialRoute: '/',



          routes: {


            '/': (context) =>
                const LoginPage(),



            '/signup': (context) =>
                const SignupPage(),



            '/home': (context) =>
                const HomePage(),



            '/transactions': (context) =>
                const TransactionsPage(),



            '/reports': (context) =>
                const ReportsPage(),



            '/profile': (context) =>
                const ProfilePage(),



          },

        );

      },

    );

  }

}