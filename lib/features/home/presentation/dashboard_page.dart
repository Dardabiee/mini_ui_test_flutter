import 'dart:math';

import 'package:education_ui_app/features/home/presentation/home_page.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  static String routeName = '/dashboard'; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 380,
              width: 380,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: const Color.fromARGB(148, 0, 0, 0), width: 2),
                color:Colors.white
              ),
              child: Lottie.asset('assets/icons/splash.json'),
            ),
            SizedBox(height: 20,),
            Text('Your Next Online School', style: TextStyle(color: Colors.black, fontSize: 40, fontWeight: FontWeight.w600, height: 1),),
            SizedBox(height: 50,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
              },
              child: Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 179, 144, 255),
                  border: Border.all(width: 3, color: Colors.black),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 35,),
              ),
            )
          ],
        ),
      ),
    );
  }
}