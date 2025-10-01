import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/App_Color.dart';
import 'package:islami/ui/Home/Home_Screen.dart';
import 'package:islami/ui/info_screen/info_screen.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});
  static const String routeName = 'Start Screen';

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  @override
  void initState() {
    super.initState();
Future.delayed(Duration(seconds: 5),(){
  Navigator.pushReplacementNamed(context, InfoScreen.routeName);
});
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Image.asset('assets/Islami Files/PNG Images/OBJECTS.png',
                width:size.width *0.6),
          ).zoomIn().slideUp(),
          Positioned(
            bottom: 32,
            child: Image.asset('assets/Islami Files/PNG Images/Group 29.png',
                width:size.width *0.4).zoomIn().slideUp(),
          )
        ],
      ),
    );
  }
}