import 'package:flutter/material.dart';
import 'package:islami/ui/Home/Home_Screen.dart';
import 'package:islami/ui/Start_screen/Start_Screen.dart';
import 'package:islami/ui/hadeth_Details/hadeth_Details_Screen.dart';
import 'package:islami/ui/info_screen/info_screen.dart';
import 'package:islami/ui/sura_details/sura_details_screen.dart';

void main() {
  runApp(const islami());
}

class islami extends StatelessWidget {
  const islami({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        StartScreen.routeName :(context)=> StartScreen(),
        InfoScreen.routeName :(context)=> InfoScreen(),
        HomeScreen.routeName :(context)=> HomeScreen(),
        SuraDetailsScreen.routeName :(context)=> SuraDetailsScreen(),
        HadethDetailsScreen.routeName :(context)=> HadethDetailsScreen(),


      },

      initialRoute: StartScreen.routeName,
    );
  }
}