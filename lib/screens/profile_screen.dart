import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Text('KYC'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 600) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [FlutterLogo(size: 100), Text('Big Screen')],
            );
          } else {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [FlutterLogo(size: 100), Text('Small Screen')],
            );
          }
        },
      ),
    );
  }
}
