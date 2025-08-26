// Lecture 5 : List View + ListView Builder
import 'package:flutter/material.dart';
import 'package:flutter_lectures/pages/cart_page.dart';
import 'package:flutter_lectures/pages/home_page.dart';
import 'package:flutter_lectures/pages/login_page.dart';
void main() {

  print(test2([3,3],6));
  runApp(MyApp());
}

test2(List nums,int target){
  int count = 0;
  int second=nums[nums.length-1];
  for (int i = 0; i < nums.length; i++) {

    for (int j=i+1;j<nums.length;j++){
      print(count);
      count++;
      if (nums[i]+nums[j]==target){
        return [i,j];
      }
    }
  }
}


class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
      return MaterialApp(
        debugShowCheckedModeBanner: false,
       home: LoginPage()
      )
    ;
  }
}


