import 'package:flutter/material.dart';
import 'home_page.dart';
import 'my_ads.dart';
import 'user_profile_page.dart';

class bottom_nav_bar_example extends StatefulWidget {
  @override
  _bottom_nav_bar_exampleState createState() => _bottom_nav_bar_exampleState();
}

class _bottom_nav_bar_exampleState extends State<bottom_nav_bar_example> {
  int _selectedIndex = 0;

  // ✅ Add your pages here
  final List<Widget> _pages = [
    HomePage(),
    MyAdsPage(),
    user_profile_page(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // ✅ Show the selected page
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "My Ads",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
