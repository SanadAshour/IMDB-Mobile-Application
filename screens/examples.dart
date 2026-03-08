import 'package:flutter/material.dart';

class examplesScreen extends StatefulWidget {
  const examplesScreen({super.key});

  @override
  State<examplesScreen> createState() => _examplesScreenState();
}

class _examplesScreenState extends State<examplesScreen> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context, 
                builder: (context) {
                  return Dialog(
                    child: Container(
                      width: 200,
                      height: 200,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              TextButton(onPressed: (){}, child: Text("DELETE")),
                              TextButton(onPressed: (){}, child: Text("Cancel"))
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
                );
            }, 
            child: Text("Show Dialog")
            ),

          SizedBox(height: 12,),

        ElevatedButton(
            onPressed: () {
              showDialog(
                context: context, 
                builder: (context) {
                  return AlertDialog(
                    title: Text("Logout"),
                    content: Text("Do you want to logout?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Row(
                          children: [
                            TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Yes")),
                            TextButton(onPressed: (){Navigator.pop(context);}, child: Text("No"))
                          ],
                        ))
                    ],
                  );
                },
                );
            }, 
            child: Text("Alert Dialog")
            ),


            SizedBox(height: 12,),

          OutlinedButton(
            onPressed: () async {
              selectedDate = await showDatePicker(
                context: context, 
                firstDate: DateTime(2000), 
                lastDate: DateTime.now());

                setState(() {
                  
                });
            }, 
            child: Text("Select Date")
            ),

            Text("$selectedDate"),
            Text("${selectedDate?.day}"),

            OutlinedButton(
              onPressed: () async{
                selectedTime =await showTimePicker(
                  context: context, 
                  initialTime: TimeOfDay.now());
                  setState(() {
                    
                  });
              }, 
              child: Text("Select Time")
              ),

              Text("$selectedTime"),
            Text("${selectedTime?.minute}"),
            SizedBox(height: 12,),

            ElevatedButton(
              onPressed: (){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("HELLO THERE"),)
                  );
              }, 
              child: Text("Show message")
              ),
              SizedBox(height: 12,),

              ElevatedButton(
              onPressed: (){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    action: SnackBarAction(
                      label: "Undo", 
                      onPressed: (){}
                      ),
                    content: Text("HELLO THERE"),
                    )
                  );
              }, 
              child: Text("Show message")
              ),

          
        ],
      ),
    );
  }
}