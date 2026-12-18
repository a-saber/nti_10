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
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 100,),
              Center(
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    // color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      begin : Alignment.topCenter,
                      end : Alignment.bottomCenter,
                      colors: [
                      Colors.blue,
                      Colors.blue,
                      Colors.red
                    ]),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 5,
                         spreadRadius: 8
                      )
                    ],
                    border: Border.all(
                      color: Colors.black,
                      width: 4
                    )
                    // shape: BoxShape.circle
                  ),
                  alignment: Alignment.topLeft,
                  child: Icon(Icons.favorite),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}