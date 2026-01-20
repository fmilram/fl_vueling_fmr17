import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color.fromARGB(255, 255, 255, 255);

  static final ThemeData lightTheme = ThemeData.light().copyWith(
    primaryColor: const Color.fromARGB(255, 186, 199, 0),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color.fromARGB(255, 255, 230, 0),
      elevation: 20,
      foregroundColor: Colors.white,
      //titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
    ),

    listTileTheme: ListTileThemeData(
      iconColor: const Color.fromARGB(255, 255, 255, 255),
    ),

    //Estilo de los botones de la aplicación
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: const Color.fromARGB(255, 255, 230, 0),
      ),
    ),

    //Estilo de los botones flotantes de la aplicación
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: const Color.fromARGB(255, 255, 230, 0),
      foregroundColor: Colors.white,
      elevation: 10,
    ),

    //Estilo de los botones elevados de la aplicación
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: const Color.fromARGB(255, 255, 230, 0),
        //backgroundColor: primary,
        shape: StadiumBorder(),
        //shadowColor: const Color.fromARGB(255, 37, 69, 156),
      ),
    ),

    sliderTheme: SliderThemeData(
      activeTrackColor: const Color.fromARGB(255, 0, 0, 0),
      inactiveTrackColor: const Color.fromARGB(255, 255, 255, 255),
      thumbColor: const Color.fromARGB(255, 255, 230, 0),
    ),

    inputDecorationTheme: InputDecorationTheme(
      floatingLabelStyle: TextStyle(
        color: const Color.fromARGB(255, 255, 255, 255),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: const Color.fromARGB(255, 255, 255, 255)),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: const Color.fromARGB(255, 255, 230, 0)),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: const Color.fromARGB(255, 0, 0, 0)),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
    ),
  );
}
