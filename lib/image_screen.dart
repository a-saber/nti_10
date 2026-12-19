import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImageScreen extends StatelessWidget {
  const ImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SvgPicture.asset('assets/images/OBJECTS012 (4).svg',
          height: 200,
          width: 200,),
          // ClipRRect(
          //   borderRadius: BorderRadius.only(
          //     bottomLeft: Radius.circular(20),
          //     bottomRight: Radius.circular(20),
          //   ),
          //   child: Image.asset('assets/images/GettyImages-1315607788 3 (6).png')),
            SizedBox(height: 20,),
            Text("There are no tasks yet, Press the button To add New Task ",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w300,
              color: Color(0xFF24252C)
            ),),
            Text('Hi')
        ],
      ),
    );
  }
}