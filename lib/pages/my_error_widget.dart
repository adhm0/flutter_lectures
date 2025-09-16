import 'package:flutter/material.dart';

class MyErrorWidget extends StatelessWidget {
  const MyErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline_outlined, color: Colors.red, size: 60),
            SizedBox(height: 10),
            Text('Something went Wrong !', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
