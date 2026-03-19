import 'package:flutter/material.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({super.key, required this.title, required this.onTap});
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      
      height: 50,
      padding: EdgeInsets.all(12),
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.amberAccent,
      ),
      child: Column(
        spacing: 12,
        children: [
          Text(title),
        ]
          
      ),
    );
  }
}

