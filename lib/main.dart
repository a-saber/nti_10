import 'package:flutter/material.dart';

import 'image_screen.dart';
import 'input_screen.dart';
import 'scroll_screen.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Lexend_Deca'
      ),
      debugShowCheckedModeBanner: false,
      home: ImageScreen()
    );
  }
}
