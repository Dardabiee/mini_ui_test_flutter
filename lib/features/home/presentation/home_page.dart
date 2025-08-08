import 'package:education_ui_app/core/compenents/bottom_navigation.dart';
import 'package:education_ui_app/features/detail_alphabets/presentations/detail_alphabets_screen.dart';
import 'package:education_ui_app/features/home/widget/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class HomePage extends StatefulWidget {
  static String routeName = '/home';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final List<String> _tabs = [
    'Alphabets',
    'Numbers',
    'Shapes',
    'Colors',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(width: 2, color: Colors.black ),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: Icon(Icons.person, color: Colors.black, size: 35,),
                    ),
                    SizedBox(width: 5,),
                    Text('Hi, Kannan', style: TextStyle(fontSize: 25, color: Colors.black, fontWeight: FontWeight.w700),)
                  ],
                ),
                Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.transparent
                      ),
                      child: Icon(Icons.notifications, color: Colors.black, size: 35,),
                    ),
              ],
            ),
            SizedBox(height: 20,),
            Container(
              height: 650,
              width: 380,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(width: 3, color: Colors.black ),
                  borderRadius: BorderRadius.circular(30)
                ),
               child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                 child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Text('What would you like to learn today?', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.w600),),
                      SizedBox(height: 10,),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(_tabs.length, (index){
                            return TabItem(
                              title: _tabs[index],
                              isSelected: _selectedIndex == index, 
                              onTap: (){
                                setState(() {
                                  _selectedIndex = index;
                                });
                              }
                            );
                          }),
                        ),
                      ),
                      SizedBox(height: 20,),
                      Container(
                        height: 210,
                        width: 350,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 255, 203, 243),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(width: 3, color:  Colors.black)
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              left:120,
                              bottom: 20,
                              child:  Lottie.asset('assets/icons/alphabets-icon.json', width: 200, height: 180)),
                              Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 20),
                              child:     
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Learn\nAlphabets?', style: TextStyle( height: 1,fontSize: 27, fontWeight: FontWeight.w500, color: Colors.black),),
                                      Text('Introduction', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.red[300]),),
                                      SizedBox(height: 10,),
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailAlphabetsScreen()));
                                        },
                                        child: Container(
                                          height: 45,
                                          width: 45,
                                          decoration: BoxDecoration(
                                            color: Color.fromARGB(255, 252, 251, 255),
                                            border: Border.all(width: 2, color: Colors.black),
                                            borderRadius: BorderRadius.circular(10)
                                          ),
                                          child: Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 35,),
                                        ),
                                      ),
                                    ],
                                  ),
                              ),
                            ],
                        ),
                      ),
                      SizedBox(height: 20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CardWidget(text: 'Join\nLive class', icon: 'assets/icons/video-player.json', onTap: () {  }, color: Color.fromARGB(207, 253, 255, 199),),
                          SizedBox(width: 25,),
                          CardWidget(text: "Alphabet\nWritting", icon:'assets/icons/Writing.json', onTap: (){}, color: Color.fromARGB(255, 190, 217, 255),)
                        ],
                      ),
                  ],
                 ),
               ),
            ),
          ],
        ),
      ),
     
    );
  }
}

class CardWidget extends StatelessWidget {
  final String text;
  final String icon;
  final VoidCallback onTap;
  final Color color;

  const CardWidget({
    super.key, required this.text, required this.icon, required this.onTap, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      width: 150,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(width: 3, color: Colors.black)
      ),
      child: Stack(
        children: [
          Positioned(
          left:50,
          bottom: 20,
          child:  Lottie.asset(icon, width: 100, height: 100)),
            Padding(
             padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text, style: TextStyle(height: 1,fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black,)
                ),
                SizedBox(height: 10,),
                    GestureDetector(
                      onTap: onTap,
                      child: Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 252, 251, 255),
                          border: Border.all(width: 1, color: Colors.black),
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 25,),
                      ),
                    ),
              ],
            ),
          ),
        ],
      )
    );
  }
}