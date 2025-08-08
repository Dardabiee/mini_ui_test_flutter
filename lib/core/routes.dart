import 'package:education_ui_app/features/home/presentation/dashboard_page.dart';
import 'package:education_ui_app/features/home/presentation/home_page.dart';
import 'package:education_ui_app/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';

final Map<String, WidgetBuilder> routes = {
    HomePage.routeName: (context) => HomePage(),
    DashboardPage.routeName: (context) => DashboardPage()
};