import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: Icon(Icons.arrow_back, color: Colors.blue,),
          title: Text("Home Screen", style: TextStyle(
            color: Colors.red
          ),),
          actions: [
            Text('btn 01'),
            Icon(Icons.check)
          ],
        ),
        body: Center(child: Text("Hello World", style: TextStyle(
          color: Colors.blue,
          fontSize: 25,
          fontWeight: FontWeight.w900,
          letterSpacing: 2,
          wordSpacing: 2,
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.wavy,
          decorationThickness: 4,
          decorationColor: Colors.red,
        ),)),
      ),
    );
  }
}