import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
                  "Welcome Back!",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 30.h),

                CustomTextFormField(
                  label: "Email ID or Mobile no.",
                  hintText: "Enter your email or mobile no.",
                ),

                SizedBox(height: 20.h),

                PasswordTextFormField(
                  label: "Password",
                  hintText: "Enter your password",
                ),

                SizedBox(height: 17.h),

                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF002A4B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 17.h),

                CustomFigmaButton(
                  text: "Login",
                  onPressed: () {},
                ),

                SizedBox(height: 20.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Signup",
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
