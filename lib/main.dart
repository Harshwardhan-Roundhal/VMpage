import 'package:flutter/material.dart';
import 'package:login_page/pages/login_page.dart';
import 'package:login_page/placeholders/dhuaa.dart';
import 'package:login_page/placeholders/dhuaa_password.dart';

import 'package:login_page/widgets/customfigmabutton.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        fontFamily: "Manrope",
      ),
      home: const SignUpPage(),
    );
  }
}

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // <-- CENTERED
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Top Illustration
                Image.asset(
                  "assets/car_image.png", // <-- Replace with your asset
                  height: 218,
                  width: 162,
                ),

                const SizedBox(height: 20),
                const Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 30),

                // Email / Mobile Input Label
                const SizedBox(height: 5),

                // // Email Field
                // CustomTextFormField(hintText: "Enter email"),
                CustomTextFormField(
                  label: "Enter email ID or mobile no.",
                  hintText: "Enter your email or mobile no.",
                ),

                const SizedBox(height: 20),

                // Password Label
                const SizedBox(height: 5),

                // Password Field
                PasswordTextFormField(
                  label: "Password",
                  hintText: "Set up a password",
                ),

                const SizedBox(height: 30),

                // Sign Up Button
                CustomFigmaButton(text: "Sign Up", onPressed: () {}),

                const SizedBox(height: 20),

                // Already Have Account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account?",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: Color(0xFF002A4B),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
