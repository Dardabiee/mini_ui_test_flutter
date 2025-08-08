// file: alphabet_list_item.dart
import 'package:education_ui_app/features/detail_alphabets/model/model.dart';
import 'package:flutter/material.dart';

class AlphabetListItem extends StatelessWidget {
  final AlphabetClass item;

  const AlphabetListItem({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color:  Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(width: 2, color: Colors.black)
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(width: 1, color: Colors.black)
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 35,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1
                    ),
                  ),
             
                  Text(
                    '${item.time} min',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: Colors.black),
                borderRadius: BorderRadius.circular(10)
              ),
              child: const Icon(
                Icons.lock_rounded,
                color: Colors.deepPurpleAccent,
                size: 25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}