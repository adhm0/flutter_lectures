import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_lectures/models/posts_model.dart';

class AppController extends ChangeNotifier {
  Dio dio = Dio();
  bool isLoading = false;
  List<PostModel> posts = [];
  bool isError = false;
  getData() async {
    try {
      isLoading = true;
      notifyListeners();
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/posts',
        options: Options(headers: {'content-type': 'Application-json'}),
      );
      final data = response.data;

      posts = (data as List).map((post) => PostModel.fromJson(post)).toList();
      print(posts[98].title);
    } catch (error) {
      isError = true;
      notifyListeners();
      print(error.toString());
    } finally {
      print('loading = false');
      isLoading = false;
      notifyListeners();
    }
  }
}
