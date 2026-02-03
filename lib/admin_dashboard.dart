import 'package:flutter/material.dart';
import 'lock_list_page.dart';

class AdminDashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Inside Lock List button
            SizedBox(
              width: 220,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () { 
                  Navigator.push(
                      context,
                     MaterialPageRoute(
                      builder: (context) =>
                     LockListPage(title: "Inside Lock List"),
                          ),
                        );
                },
                child: Text("Inside Lock List"),
              ),
            ),

            SizedBox(height: 20),

            // Outside Lock List button
            SizedBox(
              width: 220,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                Navigator.push(
                      context,
                     MaterialPageRoute(
                      builder: (context) =>
                     LockListPage(title: "Outside Lock List"),
                          ),
                        );
                },
                child: Text("Outside Lock List"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
