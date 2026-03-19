
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Column(children: [CircleAvatar(), Text('data')]),
          ),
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
