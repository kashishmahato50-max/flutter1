import 'package:flutter/material.dart';

class AppToWeb extends StatelessWidget {
  const AppToWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth >= 800;

        return Scaffold(
          appBar: AppBar(
            title: const Text("My Website"),

            // Show menu button only on small screen
            leading: isDesktop
                ? null
                : Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    ),
                  ),

            // Show navbar items in AppBar for big screens
            actions: isDesktop
                ? [
                    TextButton(
                      onPressed: () {},
                      child: const Text("Home",
                          style: TextStyle(color: Colors.white)),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text("About",
                          style: TextStyle(color: Colors.white)),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text("Contact",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ]
                : null,
          ),

          // Drawer only for small screens
          drawer: isDesktop
              ? null
              : Drawer(
                  child: ListView(
                    children: const [
                      DrawerHeader(
                        decoration: BoxDecoration(color: Colors.blue),
                        child: Text("Menu",
                            style:
                                TextStyle(color: Colors.white, fontSize: 20)),
                      ),
                      ListTile(title: Text("Home")),
                      ListTile(title: Text("About")),
                      ListTile(title: Text("Contact")),
                    ],
                  ),
                ),

          body: const Center(child: Text("Responsive Web Layout")),
        );
      },
    );
  }
}
