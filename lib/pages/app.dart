import 'package:flutter/material.dart';
import 'package:flutter_lectures/controllers/app_controller.dart';
import 'package:flutter_lectures/pages/cart_page.dart';
import 'package:flutter_lectures/pages/counter_page.dart';
import 'package:flutter_lectures/pages/home_page.dart';
import 'package:flutter_lectures/pages/loading_page.dart';
import 'package:flutter_lectures/pages/login_page.dart';
import 'package:flutter_lectures/pages/my_error_widget.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  List<Widget> pages = [Home(), LoginPage(), CartPage(), CounterPage()];
  int currentIndex = 3;
  @override
  Widget build(BuildContext context) {
    return Consumer<AppController>(
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            title: Text(
              'Lecture 9 Apis',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontStyle: FontStyle.italic,
              ),
            ),
            // centerTitle: true,
            actions: [
              IconButton(
                onPressed: () {
                  value.getData();
                },
                icon: Icon(Icons.refresh),
              ),
            ],
          ),
          body: value.isLoading
              ? LoadingPage()
              : value.isError
              ? MyErrorWidget()
              : ListView.separated(
                  separatorBuilder: (context, index) =>
                      Divider(height: 2, color: Colors.grey),
                  itemCount: value.posts.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Icon(Icons.person),
                      trailing: Icon(Icons.more_vert),
                      onTap: () {},
                      title: Text(value.posts[index].title!),
                      subtitle: Text(value.posts[index].body!),
                    );
                  },
                ),

          backgroundColor: Colors.white,
          bottomNavigationBar: Container(
            height: 90,
            child: BottomNavigationBar(
              onTap: (value) {
                currentIndex = value;
                print(currentIndex);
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
      },
    );
  }
}
