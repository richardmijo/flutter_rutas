/*import 'package:flutter/widgets.dart';
import 'package:flutter_rutas/screens/details_screen.dart';
import 'package:flutter_rutas/screens/home_screen.dart';
import 'package:flutter_rutas/screens/settings_screen.dart';

class AppRoutes {
  static const String home = 'home';
  static const String details = 'details';
  static const String settings = 'settings';
  // mas variables

  static Map<String, WidgetBuilder> getRoutes(){
    return {
      home: (context)=> HomeScreen(),
      details: (context)=> DetailsScreen(),
      settings: (context)=> SettingsScreen(),
      // instanciar el widget
    };
  }
}*/

import 'package:flutter_rutas/screens/details_screen.dart';
import 'package:flutter_rutas/screens/form_screen.dart';
import 'package:flutter_rutas/screens/home_screen.dart';
import 'package:flutter_rutas/screens/settings_screen.dart';
import 'package:go_router/go_router.dart';

final appRoute = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state)=>HomeScreen()),
    GoRoute(path: '/details', builder: (context,state)=> DetailsScreen()),
    GoRoute(path: '/settings', 
      builder: (context, state)=> SettingsScreen(),
      routes: [
        GoRoute(path: 'form', builder: (context, state)=> FormScreen())
      ],
    )
  ]
);