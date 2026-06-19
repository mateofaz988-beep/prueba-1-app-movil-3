import 'package:flutter/material.dart';
import '../screens/ejercicio1Screen.dart';
import '../screens/ejercicio2Screen.dart';
import '../screens/ejercicio3Screen.dart';
import '../screens/ejercicio4Screen.dart';

class AppRouter {
  static const String ejercicio1 = '/ejercicio1';
  static const String ejercicio2 = '/ejercicio2';
  static const String ejercicio3 = '/ejercicio3';
  static const String ejercicio4 = '/ejercicio4';

  static Route<dynamic> generarRuta(RouteSettings settings) {
    switch (settings.name) {
      case ejercicio1:
        return MaterialPageRoute(builder: (_) => const Ejercicio1Screen());
      case ejercicio2:
        return MaterialPageRoute(builder: (_) => const Ejercicio2Screen());
      case ejercicio3:
        return MaterialPageRoute(builder: (_) => const Ejercicio3Screen());
      case ejercicio4:
        return MaterialPageRoute(builder: (_) => const Ejercicio4Screen());
      default:
        return MaterialPageRoute(builder: (_) => const Ejercicio1Screen());
    }
  }
}
