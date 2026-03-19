import 'package:flutter/material.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int totalValue = 0;
  @override
  Widget build(BuildContext context) {
    // final productId = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ElevatedButton(
                child: Text('Increment'),
                onPressed: () {
                  increment();
                },
              ),

              Center(child: Text('My sum is ${totalValue}')),
              ElevatedButton(
                child: Text('Decrement'),
                onPressed: () {
                  decrement();
                },
              ),
              Column(
                children: [
                  Text('One', style: TextStyle(fontSize: 12)),
                  Text('One', style: TextStyle(fontSize: 32)),
                  Image(image: AssetImage('assets/photo/camera.jpg'))
                ],
              ),
              //Center(child: Text('My sum is ${totalValue}')),
            ],
          ),
        ),
      ),
    );
  }

  void increment() {
    setState(() {
      totalValue++;
    });
  }

  void decrement() {
    setState(() {
      totalValue--;
    });
  }
}
