import 'package:flutter/material.dart';
import 'package:osolutions_riverpod/add_to_cart/presentation/cart_screen.dart';
import 'package:osolutions_riverpod/core/routes/routes.dart';
import 'package:osolutions_riverpod/home/presentation/screens/tasks_screen.dart';

import '../../login/presentation/login_screen.dart';
import '../../upload_images/upload_images_screen.dart';

class AppRoutes {
  static Route? onGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case Routes.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.allTask:
        return MaterialPageRoute(builder: (_) => TasksScreen());
      case Routes.addToCart:
        return MaterialPageRoute(builder: (_) => CartScreen());
        case Routes.uploadImages:
        return MaterialPageRoute(builder: (_) => UploadImagesScreen());
      default:
        return null;
    }
  }
}
