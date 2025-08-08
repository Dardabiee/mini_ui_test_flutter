import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const TabItem({super.key, required this.title, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Color.fromARGB(255, 190, 161, 254) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 2, color: Colors.black),
        ),
        child: Text(title, style: TextStyle(
          color: Colors.black, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),),
      ),
    );
  }
}