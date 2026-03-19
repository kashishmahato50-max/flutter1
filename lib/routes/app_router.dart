import 'package:flutter_application_2/app_theme/app_theme.dart';
import 'package:flutter_application_2/model/user_model.dart';
import 'package:flutter_application_2/routes/app_routes.dart';
import 'package:flutter_application_2/routes/app_to_web.dart';
import 'package:flutter_application_2/screens/kyc_screen.dart';

import 'package:flutter_application_2/screens/main_screen.dart';
import 'package:flutter_application_2/screens/product_screen.dart';
import 'package:flutter_application_2/screens/profile_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: AppRoutes.mainScreen,
        builder: (context, state) => MainScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => ProductScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => ProfileScreen(),
      ),

      GoRoute(
        path: AppRoutes.product,
        builder: (context, state) {
          String isLogin = state.extra.toString();
          print('isLogin$isLogin');
          return ProductScreen();
        },
      ),
      GoRoute(path: AppRoutes.web, builder: (context, state) => AppToWeb()),
      GoRoute(
        path: AppRoutes.kyc,
        builder: (context, state) {
          UserModel user = state.extra as UserModel;
          return KycScreen(userModel: user);
        },
      ),
    ],
  );
}
