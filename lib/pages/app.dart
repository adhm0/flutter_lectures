import 'package:flutter/material.dart';
import 'package:flutter_lectures/pages/cart_page.dart';
import 'package:flutter_lectures/pages/counter_page.dart';
import 'package:flutter_lectures/pages/home_page.dart';
import 'package:flutter_lectures/pages/login_page.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  List<Widget> pages = [Home(), LoginPage(), CartPage(), CounterPage()];
  int currentIndex = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        height: 90,
        child: BottomNavigationBar(
          onTap: (value) {
            setState(() {
              currentIndex = value;
              print(currentIndex);
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 14,
          showUnselectedLabels: false,
          showSelectedLabels: false,
          selectedItemColor: Colors.indigo,
          unselectedItemColor: Colors.grey.shade600,
          elevation: 8.0,
          currentIndex: currentIndex,
          items: [
            BottomNavigationBarItem(label: 'home', icon: Icon(Icons.home)),
            BottomNavigationBarItem(
              label: 'settings',
              icon: Icon(Icons.settings),
            ),
            BottomNavigationBarItem(
              label: 'products',
              icon: Icon(Icons.production_quantity_limits),
            ),
            BottomNavigationBarItem(
              label: 'counter',
              icon: Icon(Icons.notification_add),
            ),
          ],
        ),
      ),
    );
  }
}
