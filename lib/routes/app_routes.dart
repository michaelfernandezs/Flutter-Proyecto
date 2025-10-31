import 'package:first_app_flutter/pages/calulator.dart';
import 'package:first_app_flutter/pages/carro2.dart';
import 'package:first_app_flutter/pages/imc.dart';
import 'package:first_app_flutter/pages/pages.dart';
import 'package:first_app_flutter/widgets/gender_selector.dart';
import 'package:flutter/material.dart';
import 'package:first_app_flutter/models/models.dart';

class AppRoutes {
  static const initialRoute = 'home';

  static final  options = <MenuOption>[

    MenuOption(
        route: 'buttons',
        icon: Icons.smart_button,
        name: 'Botones',
        screen: const ButtonsPage()),
    MenuOption(
        route: 'colraw',
        icon: Icons.view_column,
        name: 'Filas y Columnas',
        screen: const ColRow()),
    MenuOption(
        route: 'ejercicios',
        icon: Icons.calculate,
        name: 'Ejercicios',
        screen: const EjerciciosPage()),
    MenuOption(
        route: 'containers',
        icon: Icons.view_in_ar,
        name: 'Containers',
        screen: const ContainerPages()),
        MenuOption(route: 'carrito', icon: Icons.work_outline_rounded, name: 'Carrito', screen: const Carrito()),
            MenuOption(
        route: 'containers',
        icon: Icons.view_in_ar,
        name: 'Containers',
        screen: const Cards()),
        MenuOption(route: 'cards', icon: Icons.work_outline_rounded, name: 'Dialogs', screen: const ChatPage()),

        MenuOption(route: 'Calculator', icon: Icons.calculate_rounded, name: 'Calculator', screen: const CalculatorPage()),
         MenuOption(route: 'Hola', icon: Icons.safety_check, name: 'Hola', screen: const Hola()),
          MenuOption(route: 'Hola', icon: Icons.safety_check, name: 'IMC', screen: const ImcResultCard())
        



    

  ];
  static Map<String, Widget Function(BuildContext)> getMenu() {
    Map<String, Widget Function(BuildContext)> appRoutes = {};
    appRoutes.addAll({'home': (context) => const HomePage()});
    for (final opt in options) {
      appRoutes.addAll({opt.route: (context) => opt.screen});
    }
    return appRoutes;
  }
}