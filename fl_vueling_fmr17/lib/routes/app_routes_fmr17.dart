import 'package:fl_iberia_fmr17/models/menu_options_fmr17.dart';
import 'package:fl_iberia_fmr17/screens/EspaciosScreen_fmr17.dart';
import 'package:fl_iberia_fmr17/screens/HomeScreen_fmr17.dart';
import 'package:fl_iberia_fmr17/screens/ListviewScreen_fmr17.dart';
import 'package:fl_iberia_fmr17/screens/OrganizaviajeScreen_fmr17.dart';
import 'package:fl_iberia_fmr17/screens/RegisterScreen_fmr17.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const initialRoute = 'home';

  static final menuOptions = <MenuOption>[
    MenuOption(
      route: 'home',
      icon: Icons.home_max_outlined,
      name: 'Home Screen',
      screen: const HomeScreen(),
    ),
    MenuOption(
      route: 'registerscreen',
      icon: Icons.data_array,
      name: 'Register Screen',
      screen: const RegisterScreen(),
    ),
    MenuOption(
      route: 'listviewScreen',
      icon: Icons.list_sharp,
      name: 'Listview Screen',
      screen: const ListviewScreen(),
    ),
    MenuOption(
      route: 'organizar',
      icon: Icons.arrow_back,
      name: 'Organizarviaje Screen',
      screen: const OrganizaviajeScreen(),
    ),
    MenuOption(
      route: 'espacios',
      icon: Icons.card_travel_outlined,
      name: 'Espacios Screen',
      screen: const EspaciosScreen(),
    ),
  ];

  static Map<String, Widget Function(BuildContext)> getAppRoutes() {
    Map<String, Widget Function(BuildContext)> appRoutes = {};

    for (final option in menuOptions) {
      appRoutes.addAll({option.route: (BuildContext context) => option.screen});
    }

    return appRoutes;
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => HomeScreen());
  }
}
