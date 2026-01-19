import 'package:flutter/material.dart';

import 'constants.dart';

ThemeData theme(){
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    // appBarTheme: appBarTheme(),
    // textTheme: textTheme(),
    visualDensity: VisualDensity.adaptivePlatformDensity
  );
}

AppBarTheme appBarTheme() {
  return const AppBarTheme(
    color: Colors.white,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.black),
    titleTextStyle: TextStyle(
      color: Color(0XFF8B8B8B),
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  );
}

TextTheme textTheme() {
  return const TextTheme(
    bodyLarge: TextStyle(color: kTextColor),
    bodyMedium: TextStyle(color: kTextColor),
  );
}

InputDecorationTheme inputDecorationTheme(){
  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: kBorderColor),
    gapPadding: 5,
  );
  return InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.always,
    contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    enabledBorder: outlineInputBorder,
    focusedBorder: outlineInputBorder,
    border: outlineInputBorder,
  );
}

BoxDecoration boxDecoration(double radius) {
  return BoxDecoration(
    color: Color(0xff4CAF50),
      // image: DecorationImage(
      //     image: AssetImage(
      //         "assets/background.png"),
      //     fit: BoxFit.cover),
      borderRadius: BorderRadius.circular(radius));
}

BoxDecoration boxDecoration1(double radius,Color color) {
  return BoxDecoration(
     color: color,
      // image: DecorationImage(
      //     // image: AssetImage(
      //     //     'assets/background10.png'
      //     // ),
      //     // fit: BoxFit.cover
      // ),
      borderRadius: BorderRadius.circular(radius)
  );
}

Widget buildSubmitButton() {
  return InkWell(
      child: Container(
        width: 50.0,
        height: 50.0,
        decoration: boxDecoration(50.0),
        child: Icon(Icons.check),
      )
  );
}

BoxDecoration containerDecoration() {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(15.0),
    color: Colors.grey.shade900,
  );
}