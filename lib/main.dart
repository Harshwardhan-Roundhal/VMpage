import 'package:flutter/material.dart';
import 'package:login_page/pages/login_page.dart';
import 'package:login_page/placeholders/dhuaa.dart';
import 'package:login_page/placeholders/dhuaa_password.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:login_page/widgets/customfigmabutton.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 640), // <-- Same size as your designer
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            fontFamily: "Manrope",
          ),
          home: child,
        );
      },
      child: const SignUpPage(),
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
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                SizedBox(height: 20.h),

                // Top Illustration
                Image.asset(
                  "assets/car_image.png",
                  height: 218.h,
                  width: 162.w,
                ),

                SizedBox(height: 20.h),

                Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 30.h),

                CustomTextFormField(
                  label: "Enter email ID or mobile no.",
                  hintText: "Enter your email or mobile no.",
                ),

                SizedBox(height: 20.h),

                PasswordTextFormField(
                  label: "Password",
                  hintText: "Set up a password",
                ),

                SizedBox(height: 30.h),

                CustomFigmaButton(
                  text: "Sign Up",
                  onPressed: () {},
                ),

                SizedBox(height: 20.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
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
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: const Color(0xFF002A4B),
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
