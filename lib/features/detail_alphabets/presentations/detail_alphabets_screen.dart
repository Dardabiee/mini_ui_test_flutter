import 'package:education_ui_app/features/detail_alphabets/model/model.dart';
import 'package:education_ui_app/features/detail_alphabets/widget/list_item.dart';
import 'package:flutter/material.dart';

class DetailAlphabetsScreen extends StatelessWidget {
  const DetailAlphabetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Alphabets', style: TextStyle(color: Colors.black),),
        centerTitle: true,
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.black, size: 30,),
          ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 380,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(width: 2, color: Colors.black)
              ),
              child: Image.asset('assets/images/alphabet.jpg'),
            ),
            const SizedBox(height: 20,),
            const Text('Learn Alphabets', style: TextStyle(fontSize: 25, color: Colors.black, fontWeight: FontWeight.w700),),
            Text("Learning the alphabet is fundamental for literacy as it forms the basis for reading, writing, and spelling. It also enhances language development, cognitive skills, and boosts confidence. Understanding the connection between letters and sounds (phonics) is crucial for decoding words and developing strong reading skills.", style: TextStyle(fontSize: 13, color: Colors.black38, height: 1, fontWeight: FontWeight.w400),),
            SizedBox(height: 20,),
            Expanded(
              child: ListView.builder(
                itemCount: listAlphabetClass.length,
                itemBuilder: (context, index){
                  final item = listAlphabetClass[index];
                  return AlphabetListItem(item: item);
                }
              ),
            )
          ],
        ),
      ),
    );
  }
}