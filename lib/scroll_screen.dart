
import 'package:flutter/material.dart';

class ScrollScreen extends StatelessWidget {
  const ScrollScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // backgroundColor: Colors.grey,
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
            SizedBox(height: 20,),

            CustomSearchBar(),
            SizedBox(height: 20,),
        
            SizedBox(
              height: 100,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemBuilder:  (context, index) => OnlineUserBuilder(), 
                separatorBuilder: (context, index) => SizedBox(width: 10,), 
                itemCount: 10,
                scrollDirection: Axis.horizontal,
              ),
            ),

            SizedBox(height: 20,),

            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemBuilder: (context, index)=> UserChatBuilder(), 
                separatorBuilder: (context, index)=> SizedBox(height: 10,), 
                itemCount: 20
              ),
            )
        
        
            
        
          ],
        ),
      );
  }
}

class UserChatBuilder extends StatelessWidget {
  const UserChatBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
         Stack(
          alignment: Alignment.bottomRight,
           children: [
             CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage("https://mir-s3-cdn-cf.behance.net/project_modules/fs_webp/b9cd58102281863.5f32ee45da5ef.png"),
              
            ),
            CircleAvatar(
              radius: 8,
              backgroundColor: Colors.white,
              child: CircleAvatar(radius: 5, backgroundColor: Colors.green,))

           ],
         ),
        SizedBox(width: 20,),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('User Name'),
              Text('your message shows here', style: TextStyle(
                fontSize: 12,
                color: Colors.grey
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              ),
              
          
            ],
          ),
        )
      ],
    );
  }
}

class OnlineUserBuilder extends StatelessWidget {
  const OnlineUserBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage("https://mir-s3-cdn-cf.behance.net/project_modules/fs_webp/b9cd58102281863.5f32ee45da5ef.png"),
        ),
    
        SizedBox(height: 5,),
        Text('User name')
      ],
    );
  }
}

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(
              "https://mir-s3-cdn-cf.behance.net/project_modules/fs_webp/b9cd58102281863.5f32ee45da5ef.png"),
          ),
          SizedBox(width: 20,),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey,
                ),
                borderRadius: BorderRadius.circular(20)
              ),
            
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Text('Find your friends', style: TextStyle(
                      color: Colors.grey
                    ),),
                  ),
                  Icon(Icons.mic, color: Colors.grey)
                ],
              ),
            ),
          )
      
          // Container(
          //   height: 150,
          //   width: 200,
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(15),
          //     image: DecorationImage(
          //       fit: BoxFit.cover,
          //       image: NetworkImage("https://mir-s3-cdn-cf.behance.net/project_modules/fs_webp/b9cd58102281863.5f32ee45da5ef.png"))
          //   ),
          // )
      
          // Image.network("https://mir-s3-cdn-cf.behance.net/project_modules/fs_webp/b9cd58102281863.5f32ee45da5ef.png",
          //   height: 100,
          //   width: 100,
          // )
        ],
      ),
    );
  }
}