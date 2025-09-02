import 'package:flutter/material.dart';
import 'package:flutter_lectures/helpers/helpers_functions.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final formState = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Text('Show'),
      ),
      body: Form(
        key: formState,
        child: ListView(
          children: [
            SizedBox(height: 50),
            Align(
              alignment: Alignment.center,
              child: Text(
                'Welcome Back',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20),
            Image.asset('assets/logo.png', height: 100, width: 10),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.center,
              child: Text(
                'Login with Email and Password',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20),

            Container(
              margin: EdgeInsets.only(left: 20),
              child: Text('Email', style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: TextFormField(
                controller: emailController,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Email can not be empty';
                  }
                  if (!isValidEmail(value!)) {
                    return 'Not a Valid Email';
                  }
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: Colors.deepPurple,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.deepPurple),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            Container(
              margin: EdgeInsets.only(left: 20),
              child: Text('Password', style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: TextFormField(
                obscureText: true,
                validator: (value) {
                  if (value!.length < 6) {
                    return 'Password must be 6 character at least';
                  }
                },
                controller: passwordController,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.remove_red_eye_rounded,
                      color: Colors.deepPurple,
                    ),
                  ),
                  prefixIcon: Icon(Icons.password, color: Colors.deepPurple),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.deepPurple),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Align(
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.deepPurple),
                ),
                onPressed: () {
                  if (!formState.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        showCloseIcon: true,
                        padding: EdgeInsets.zero,
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                        content: Text(
                          'Email and Password must be 6 character at least',
                        ),
                      ),
                    );
                  }
                },
                child: Text('Login', style: TextStyle(color: Colors.white)),
              ),
            ),
            SizedBox(height: 10),
            Align(
              child: TextButton(
                onPressed: () {},
                child: Text('dont have an account ? Please Sign up'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
