import 'package:flutter/material.dart';

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  PageController pc = PageController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pc,
        scrollDirection: Axis.vertical,
        onPageChanged: (index){
          print(index);
        },
        children: [
          Container(color: Colors.red,child: TextButton(onPressed: (){}, child: Text("Next")),),
          Container(color: Colors.blue,),
          Container(color: Colors.yellowAccent,),
        ],
      ),
    );
  }
}