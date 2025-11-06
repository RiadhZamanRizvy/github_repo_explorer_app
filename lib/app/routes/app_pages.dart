import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../modules/first_page/first_page.dart';
import '../modules/home_page/home_page.dart';
import '../modules/repository_details/repository_details.dart';

class AppPages {
  static const initial = '/';

  static final routes = [
    GetPage(
      name: initial,
      page: () => AnimatedSplashScreen(
        splash: const FaIcon(FontAwesomeIcons.github,
          size: 80,
          color: Colors.blue,
        ),
        nextScreen: FirstPage(),
      ),
    ),
    // GetPage(
    //   name: initial,
    //   page: () => FirstPage(),
    // ),
    GetPage(
      name: '/home',
      page: () => HomePage(),
    ),
    GetPage(
      name: '/repository-details',
      page: () => RepositoryDetailsPage(),
    ),
  ];
}