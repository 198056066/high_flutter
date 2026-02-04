import 'package:flutter/cupertino.dart';
import 'app_observers.dart';
import 'package:get/get.dart';
import 'package:test_windows/pages/TargetPage.dart';
import 'package:test_windows/pages/HomePage.dart';
import 'package:test_windows/pages/SecondPage.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = AppRoutes.INITIAL;
  static final RouteObserver<Route> observer = RouteObservers();
  static List<String> history = [];
  static final List<GetPage> routes = [
    
    /// target
    GetPage(
      transitionDuration: const Duration(milliseconds: 0),
      name: AppRoutes.TargetPage,
      page: () => const TargetPage(),
      // binding: ServerBinding(),
    ),
    
    /// home
    GetPage(
      transitionDuration: const Duration(milliseconds: 0),
      name: AppRoutes.HomePage,
      page: () => const HomePage(),
      // binding: ServerBinding(),
    ),
    
    /// second
    GetPage(
      transitionDuration: const Duration(milliseconds: 0),
      name: AppRoutes.SecondPage,
      page: () => const SecondPage(windowArgs: {}),
      // binding: ServerBinding(),
    ),
];
}
