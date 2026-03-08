import 'package:flutter/material.dart';
import 'package:imdb/screens/example_page.dart';
import 'package:imdb/screens/examples.dart';
import 'package:imdb/screens/home_screen.dart';
//import 'package:imdb/screens/page_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  var pages = [
    HomeScreen(),
    examplesScreen(),
    ExamplePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          selectedIndex = index;
          setState(() {
            
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home"
            ),
          
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search"
            ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings"
            )
        ],
        ),
    );
  }
}