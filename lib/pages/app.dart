import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lectures/models/post_model.dart';
import 'package:flutter_lectures/pages/cart_page.dart';
import 'package:flutter_lectures/pages/counter_page.dart';
import 'package:flutter_lectures/pages/error_widget.dart';
import 'package:flutter_lectures/pages/home_page.dart';
import 'package:flutter_lectures/pages/login_page.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  Dio dio = Dio();
  bool isLoading = false;
  bool isError = false;
  List<PostModel> posts = [];
  Future<void> getData() async {
    try {
      isLoading = true;
      await Future.delayed(Duration(seconds: 2));
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/posts',
        options: Options(headers: {'content-type': 'Application-json'}),
      );

      posts = (response.data as List)
          .map((post) => PostModel.fromJson(post))
          .toList();
      print(posts[0].body);
    } catch (error) {
      setState(() {
        isError = true;
      });
      print(error.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }

  List<Widget> pages = [Home(), LoginPage(), CartPage(), CounterPage()];
  int currentIndex = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : isError
          ? MyErrorWidget()
          : ListView.separated(
              separatorBuilder: (context, index) =>
                  Divider(height: 2, color: Colors.grey),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.person),
                  trailing: Icon(Icons.more_vert),
                  onTap: () {},
                  title: Text(posts[index].title!),
                  subtitle: Text(posts[index].body!),
                );
              },
            ),

      // Center(child: CircularProgressIndicator.adaptive()),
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
