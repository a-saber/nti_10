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
        body: Column(
          children: [
            SizedBox(
              height: 100,
              child: ListView.separated(
                 scrollDirection: Axis.horizontal,
                 separatorBuilder:  (context, index) {
                  return SizedBox(width: 10,);
                 },
                itemBuilder: (context, index) {
                  return 
                         Column(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.red,
                        ),
                        Text('Username'),
                      ],
                    );
                },
                itemCount: 10,
              ),
            ),
            // SingleChildScrollView(
            //   scrollDirection: Axis.horizontal,
            //   child: Row(
            //     children: [
            //       for(int i=0; i<10; i++)
            //       Column(
            //         children: [
            //           CircleAvatar(
            //             radius: 20,
            //             backgroundColor: Colors.red,
            //           ),
            //           Text('Username'),
            //         ],
            //       )
            //     ],
            //   ),
            // ),

            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index){
                  return CustomWidget();
                },
                itemCount: 50,
                ),
            ),


          ],
        ),
      ),
    );
  }
}

class CustomWidget extends StatelessWidget {
  const CustomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.red
                ),
                borderRadius: BorderRadius.circular(15)
              ),
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.all(15),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.amber,
                  ),
                  SizedBox(width: 20,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Hi"),
                        Text("username @ gmail . com username @ gmail.com", textAlign: TextAlign.start,
                        maxLines: 1, overflow: TextOverflow.fade,),
                      ],
                    ),
                  ),
                  // Spacer(),
              
                  Icon(Icons.favorite)
                ],
              ),
             
             );
  }
}