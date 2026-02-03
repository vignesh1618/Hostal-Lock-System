import 'package:flutter/material.dart';
import 'dart:async';

class RegisteredSuccessPage extends StatefulWidget {
  @override
  _RegisteredSuccessPageState createState() =>
      _RegisteredSuccessPageState();
}

class _RegisteredSuccessPageState extends State<RegisteredSuccessPage> {
  @override
  void initState() {
    super.initState();

    // 5 seconds 
    Timer(Duration(seconds: 5), () {
      Navigator.pop(context); // RegisterPage close
      Navigator.pop(context); // InsideLock / Return to SelectPage 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      
       Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/registered.png', // ✅ image
              height: 200,
            ),
            SizedBox(height: 20),
            Text(
              "Registered",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
