import 'package:flutter/material.dart';
import 'package:flutter_application_2/model/user_model.dart';
import 'package:flutter_application_2/routes/app_routes.dart';
import 'package:flutter_application_2/widgets/button_widget.dart';
import 'package:flutter_application_2/screens/product_screen.dart';
import 'package:flutter_application_2/widgets/my_button_widget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  TextEditingController _emailTextEditingController = TextEditingController();
  String? _name;
  String? _address;
  final _from = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //drawer: MyDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _from,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                TextFormField(
                  onSaved: (newValue) {
                    _name = newValue;
                    print("Name is $newValue");
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    label: Text('Name'),
                    hint: Text('Please enter name'),
                    hintStyle: TextStyle(color: Colors.amber),
                    prefixIcon: Icon(Icons.person, size: 34),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                TextFormField(
                  controller: _emailTextEditingController,
                  onSaved: (newValue) {
                    newValue = _emailTextEditingController.value.text;
                    print('newValue is $newValue');
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter email';
                    } else if (!value.contains('@')) {
                      return 'Please enter correct email ID';
                    }
                    return null;
                  },
                  // onChanged: (value) {
                  //   if (value.length > 2) {
                  //     print('$value');
                  //   }
                  // },
                  decoration: InputDecoration(
                    label: Text('Email'),
                    hint: Text('Please enter email'),

                    prefixIcon: Icon(Icons.email, size: 34),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                TextFormField(
                  onSaved: (newValue) {
                    _address = newValue;
                    print('Address is $_address');
                  },
                  decoration: InputDecoration(
                    label: Text('Address'),
                    hint: Text('Please enter address'),

                    prefixIcon: Icon(Icons.home_max, size: 34),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                MyButtonWidget(
                  title: 'Press Me',
                  onTap: () {
                    if (_from.currentState!.validate()) {
                      _from.currentState!.save();
                      var finalName = _name;
                      var email = _emailTextEditingController.value.text;
                      var address = _address;
                      print(
                        'Final Value of Form is $finalName, $email, $address',
                      );
                      UserModel user = UserModel(
                        name: _name!,
                        email: email,
                        address: address!,
                      );
                      context.push(AppRoutes.kyc, extra: user);
                    }
                  },
                ),

                // Text(
                //   "WELCOME TO RATERS",
                //   style: Theme.of(context).textTheme.displaySmall,
                // ),

                // SizedBox(height: 8),

                // Text(
                //   "Movie lovers network",
                //   style: TextStyle(color: Colors.grey[700], fontSize: 14),
                // ),

                // SizedBox(height: 30),

                // FaIcon(FontAwesomeIcons.facebook),
                // Icon(Icons.favorite, size: 40, color: Colors.red),
                // SocialButton(
                //   bg: Colors.blueAccent,
                //   color: Color(0xff2D6CDF),
                //   icon: Icons.facebook,
                //   onTap: () {
                //     var productId = "qwerty2";
                //     // Navigator.push(
                //     //   context,
                //     //   MaterialPageRoute(
                //     //     builder: (context) => ProductScreen(productId: productId),
                //     //   ),
                //     // );
                //     Navigator.pushNamed(
                //       context,
                //       AppRoutes.product,
                //       arguments: "111",
                //     );
                //   },
                //   text: "Facebook",
                // ),

                // Text(
                //   "Continue as Guest",
                //   style: TextStyle(color: Colors.blue, fontSize: 14),
                // ),

                // SizedBox(height: 20),

                // RichText(
                //   textAlign: TextAlign.center,
                //   text: TextSpan(
                //     style: TextStyle(color: Colors.grey[700], fontSize: 12),
                //     children: [
                //       TextSpan(text: "By registration you agree to "),
                //       TextSpan(
                //         text: "Terms of Use",
                //         style: TextStyle(
                //           color: Colors.blue,
                //           fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //       TextSpan(text: " and "),
                //       TextSpan(
                //         text: "Privacy Policy",
                //         style: TextStyle(
                //           color: Colors.blue,
                //           fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(child: Column(children: [CircleAvatar(), Text('data')])),
          ListTile(
            title: Text('Setting'),
            leading: Icon(Icons.settings),
            subtitle: Text('This is a setting page'),
          ),
          ListTile(
            title: Text('Mode'),
            leading: Icon(Icons.mode),
            subtitle: Text('Default or Dark'),
          ),
        ],
      ),
    );
  }
}
