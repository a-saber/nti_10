import 'package:flutter/material.dart';
var countries = [
  'Egypt',
  'USA',
  'Saudi-Arabia'
];
class InputScreen extends StatelessWidget {
  const InputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Input'),),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                // enabled: false,
                onChanged: (input){
                  // print(input);
                },
                onFieldSubmitted: (input){
                  print(input);
                },
                
                onTap: ()async {
                  // var selectedDate = await showDatePicker(
                  //   context: context, 
                  //   firstDate: DateTime(1900, 1, 1), 
                  //   lastDate: DateTime.now()
                  //   );
                  //   print(selectedDate);
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.blueGrey,
                  hintText: "enter your email",
                  hintStyle: TextStyle(
                    color: Colors.grey
                  ),
                  labelText: 'email',
                  prefixIcon: Icon(Icons.email),
                  suffixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      color: Colors.green
                    )
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      color: Colors.grey
                    )
                  ),
                  disabledBorder: UnderlineInputBorder(
          
                  ),
                  
                ),
              ),
              SizedBox(height: 30,),
            DropdownButtonFormField(
              items: countries.map(
                (oldElement){
                  return DropdownMenuItem(
                    value: oldElement,
                    child: Text(oldElement)
                  );
                }
              ).toList(), 
              onChanged: (value) {
                print(value);
              },

              decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.blueGrey,
                  hintText: "enter your email",
                  hintStyle: TextStyle(
                    color: Colors.grey
                  ),
                  labelText: 'email',
                  prefixIcon: Icon(Icons.email),
                  // suffixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      color: Colors.green
                    )
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      color: Colors.grey
                    )
                  ),
                  disabledBorder: UnderlineInputBorder(
          
                  ),
                  
                ),
             
            ),
            SizedBox(height: 20,),
            
            CustomCheckBox(),
            ElevatedButton(
              onPressed: (){}, 
              child: Text('Button 01'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                elevation: 5,
                shadowColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20)
                )
                // disabledBackgroundColor: Colors.grey
              ),
            ),

            TextButton(onPressed: (){}, child: Text('Button 2'),
            style: TextButton.styleFrom(
              
            ),
            ),
            IconButton(onPressed: (){}, icon: Icon(Icons.search))
            
            
            ],
          ),
        ),
      ),
    );
  }
}

class CustomCheckBox extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return CustomCheckBoxState();
  }

}
class CustomCheckBoxState extends State<StatefulWidget> {
  bool checkBox = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
              value: checkBox, 
              onChanged: (value){
                setState(() {
                  checkBox = value??false;
                });
                print(value);
              },
              title: Text('Terms & Conditions'),
              subtitle: Text('I have read & accept'),
            );
  }
  
}