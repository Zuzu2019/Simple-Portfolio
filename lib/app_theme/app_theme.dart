import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {

  ThemeData getTheme() => ThemeData(
    ///* General
    useMaterial3: true,
    ///* Texts
    textTheme: TextTheme(
      titleLarge: GoogleFonts.poppins()
        .copyWith( fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
      titleMedium: GoogleFonts.poppins()
        .copyWith( fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
      titleSmall: GoogleFonts.poppins()
        .copyWith( fontSize: 20 ),
      bodyLarge: GoogleFonts.poppins()
    ),

    scaffoldBackgroundColor: Colors.white,

    

    ///* Buttons
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStatePropertyAll(
          GoogleFonts.poppins()
            .copyWith(
              fontWeight: FontWeight.w100,
              fontSize: 20
            )
          )
      )
    ),

    ///* AppBar
    appBarTheme: AppBarTheme(
      titleTextStyle: GoogleFonts.poppins()
        .copyWith( fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black ),
    ),

  );



}