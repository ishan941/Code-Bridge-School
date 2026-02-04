import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isRemember = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 85),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 122 - 24 * 2),
                  child: Image.asset("assets/logo/LOGO (1).png"),
                ),
                SizedBox(height: 60),

                Text(
                  "Let’s Sign In.!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 10),
                Text(
                  "Login to Your Account to Continue your Courses",
                  style: TextStyle(fontWeight: FontWeight.w400),
                ),

                SizedBox(height: 40),

                TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email_outlined),
                    hintText: "Email",

                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock_outline),
                    hintText: "Password",
                    suffixIcon: Icon(Icons.visibility_off_outlined),

                    border: OutlineInputBorder(),
                  ),
                ),
                Row(
                  children: [
                    Checkbox(
                      value: isRemember,
                      onChanged: (bool? value) {
                        setState(() {
                          isRemember = !isRemember;
                        });
                      },
                    ),
                    Text("Remember me "),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
