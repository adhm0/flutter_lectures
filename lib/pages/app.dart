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
  List<PostModel> posts = [];
  bool isLoading = false;
  bool isError = false;
  void getData() async {
    try {
      setState(() {
        isLoading = true;
      });
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/posts',
        options: Options(headers: {'content-type': 'Application/json'}),
      );

      if (response.statusCode! >= 200 && response.statusCode! <= 300) {
        posts = await (response.data as List)
            .map((post) => PostModel.fromJson(post))
            .toList();
      }

      print(posts[1].title);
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
    super.initState(); // Always call this
    getData(); // Call your async method here
  }

  List<Widget> pages = [Home(), LoginPage(), CartPage(), CounterPage()];
  int currentIndex = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: Text(
          'Lecture 5 ',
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
              print('Hi from button ');
              getData();
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : isError
          ? MyErrorWidget()
          : ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(posts[index].title!),
                  subtitle: Text(
                    posts[index].body!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
            ),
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
