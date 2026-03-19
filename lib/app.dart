import 'package:flutter/material.dart';
import 'package:flutter_application_2/app_theme/app_theme.dart';
import 'package:flutter_application_2/routes/app_routes.dart';
import 'package:flutter_application_2/routes/app_router.dart';

import 'package:flutter_application_2/screens/home_screen.dart';
import 'package:flutter_application_2/screens/product_screen.dart';
import 'package:flutter_application_2/screens/profile_screen.dart';
import 'package:go_router/go_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
        routerConfig: AppRouter.router,
        theme: AppTheme.themeData,

      // onGenerateRoute: (settings) {
      //   switch (settings.name) {
      //     case '/':
      //       return MaterialPageRoute(builder: (_) => DashboardScreen());
      //     case AppRoute.profile:
      //      return MaterialPageRoute(builder: (_) => ProfileScreen());
      //   }

      // },

      //     initialRoute: AppRoute.dashBoard,
      //     routes:{
      //       AppRoute.dashBoard:(context) => DashboardScreen(),
      //       AppRoute.product: (context) {
      //       final productId = "qwerty";
      //        return ProductScreen(productId: productId);
      // },
      //       AppRoute.profile:(context)=>ProfileScreen(),
      //     },
      //       home : HomePage(),
    );
  }
}
