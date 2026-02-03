import 'package:flutter/material.dart';
import 'dart:async';
import 'register_page.dart';
import 'admin_login_page.dart';

void main() {
  runApp(MyApp());
}

// ---------------- MAIN APP ----------------
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// ---------------- SPLASH SCREEN ----------------
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // 3 seconds wait 
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SelectPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

// ---------------- SELECT PAGE (SECOND PAGE) ----------------
class SelectPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Option")),
      body: Stack(
        children: [

          // 🔹 Left Top Corner Design Image
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/images/cir.jpg',
              width: 150,
            ),
          ),

          // 🔹 3 Clickable Options
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                // Inside Lock
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  RegisterPage()),
                    );
                  },
                  child: Column(
                    children: [
                      Image.asset('assets/images/insideloook.jpg', height: 120),
                      Text("Inside Lock"),
                    ],
                  ),
                ),

                // Outside Lock
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  RegisterPage()),
                    );
                  },
                  child: Column(
                    children: [
                      Image.asset('assets/images/outside.png', height: 120),
                      Text("Outside Lock"),
                    ],
                  ),
                ),

                // Admin Login
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AdminLoginPage()),
                    );
                  },
                  child: Column(
                    children: [
                      Image.asset('assets/images/admin.png', height: 120),
                      Text("Admin Login"),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}

