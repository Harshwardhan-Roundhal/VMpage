import 'package:flutter/material.dart';
import 'package:login_page/placeholders/dhuaa.dart';
import 'package:login_page/placeholders/dhuaa_password.dart';

import 'package:login_page/widgets/customfigmabutton.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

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
                  "Welcome Back!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 30),

                // Email / Mobile Input Label
                const SizedBox(height: 5),

                // // Email Field
                // CustomTextFormField(hintText: "Enter email"),
                CustomTextFormField(
                  label: "Email ID or Mobile no.",
                  hintText: "Enter your email or mobile no.",
                ),

                const SizedBox(height: 20),

                // Password Label
                const SizedBox(height: 5),

                // Password Field
                PasswordTextFormField(
                  label: "Password",
                  hintText: "Enter your password",
                ),

                const SizedBox(height: 17),

                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF002A4B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 17),

                // Sign Up Button
                CustomFigmaButton(text: "Login", onPressed: () {}),

                const SizedBox(height: 20),

                // Already Have Account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Signup",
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
