import 'package:flutter/material.dart';

import 'input_screen.dart';
import 'scroll_screen.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InputScreen()
    );
  }
}
