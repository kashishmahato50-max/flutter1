import 'package:flutter/material.dart';
import 'package:flutter_application_2/screens/home_screen.dart';
import 'package:flutter_application_2/screens/product_screen.dart';
import 'package:flutter_application_2/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  final List pages = [HomePage(), ProductScreen(), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //   bottomNavigationBar: BottomNavigationBar(
      //     backgroundColor:Colors.amber,
      //     currentIndex: currentIndex,
      //     onTap: (index) {
      //       setState(() {
      //         currentIndex = index;
      //       });
      //     },
      //     items: [
      //       BottomNavigationBarItem(icon: Icon(Icons.home_max), label: 'Home'),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.branding_watermark),
      //         label: 'Product',
      //       ),
      //       BottomNavigationBarItem(icon: Icon(Icons.person_2), label: 'Profile'),
      //     ],
      //   ),
      appBar: AppBar(title: Text('Main Screen')),
      drawer: MyDrawer(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (int index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_max), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.branding_watermark),
            label: 'Product',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_2), label: 'Profile'),
        ],
      ),
      body: pages[currentIndex],
    );
  }
}
