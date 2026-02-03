import 'package:flutter/material.dart';

class LockListPage extends StatelessWidget {
  final String title;

  LockListPage({required this.title});

  final List<Map<String, String>> users = [
    {"name": "Logesh", "reg": "81421701938003"},
    {"name": "Sanjai", "reg": "81421701938003"},
    {"name": "Rajeswari", "reg": "81421701938003"},
    {"name": "Tamil", "reg": "81421701938003"},
    {"name": "Aarthi", "reg": "81421701938003"},
    {"name": "Manoj", "reg": "81421701938003"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.cyan,
      ),
      body: Column(
        children: [
          SizedBox(height: 10),

          // Generate mail button (optional – image-la irukku)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  print("Generate mail clicked");
                },
                child: Text("Generate mail"),
              ),
            ),
          ),

          SizedBox(height: 10),

          // List
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.cyan.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            users[index]["name"]!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(users[index]["reg"]!),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("01-02-2024"),
                          SizedBox(height: 5),
                          Text("10:00 AM"),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
