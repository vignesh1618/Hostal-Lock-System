import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'registered_success.dart';


class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController regNoController = TextEditingController();
  TextEditingController purposeController = TextEditingController();

  String currentDate = "";
  String currentTime = "";

  @override
  void initState() {
    super.initState();
    updateDateTime();
  }

  void updateDateTime() {
    DateTime now = DateTime.now();

    currentDate = DateFormat('dd-MM-yyyy').format(now);
    currentTime = DateFormat('hh:mm a').format(now);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // Top corner design
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/images/cir.jpg',
              width: 150,
            ),
          ),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 100, left: 20, right: 20),
              child: Column(
                children: [

                  // Profile image
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),

                  SizedBox(height: 30),

                  textField("Enter Name", nameController),
                  textField("Enter Register Number", regNoController),

                  // Date (Auto)
                  textDisplay(currentDate),

                  // Time (Auto)
                  textDisplay(currentTime),

                  textField("Enter Purpose", purposeController),

                  SizedBox(height: 30),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    onPressed: () {
  // simple validation
  if (nameController.text.isEmpty ||
      regNoController.text.isEmpty ||
      purposeController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Please fill all fields")),
    );
    return;
  }

  // Success page open
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => RegisteredSuccessPage(),
    ),
  );
},

                    child: Text("Register"),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget textField(String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget textDisplay(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(text),
      ),
    );
  }
}
