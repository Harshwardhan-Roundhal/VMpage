import 'package:flutter/material.dart';

class CustomFigmaButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget? leftIcon;
  final Widget? rightIcon;

  const CustomFigmaButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 320,
        height: 40,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF002A4B),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leftIcon != null) ...[
              SizedBox(
                width: 16,
                height: 16,
                child: leftIcon,
              ),
              const SizedBox(width: 8),
            ],

            /// TEXT
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w600,
                fontSize: 14,
                height: 1.4, // Figma line-height 140%
                color: Colors.white,
              ),
            ),

            if (rightIcon != null) ...[
              const SizedBox(width: 8),
              SizedBox(
                width: 16,
                height: 16,
                child: rightIcon,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
