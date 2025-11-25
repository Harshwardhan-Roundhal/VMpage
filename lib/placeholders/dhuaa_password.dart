import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class PasswordTextFormField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController? controller;

  const PasswordTextFormField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
  });

  @override
  State<PasswordTextFormField> createState() => _PasswordTextFormFieldState();
}

class _PasswordTextFormFieldState extends State<PasswordTextFormField> {
  late final TextEditingController _controller;
  bool _obscure = true;

  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();

    _controller.addListener(_update);
    _focusNode.addListener(_update);
  }

  void _update() => setState(() {});

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool hasText = _controller.text.isNotEmpty;

    // Dynamic border based on text presence
    Color borderColor = hasText
        ? const Color(0xFF1E1E1E)
        : const Color(0xFFB2B2B2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          widget.label,
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E1E1E),
          ),
        ),

        SizedBox(height: 6.h),

        // Field container
        Container(
          width: 320.w,
          height: 40.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              // Text input
              Expanded(
                child: TextFormField(
                  controller: _controller,
                  obscureText: _obscure,
                  focusNode: _focusNode,
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    height: 1.4,
                    color: const Color(0xFF1E1E1E),
                  ),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: widget.hintText,
                    hintStyle: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      height: 1.4,
                      color: const Color(0xFF757575),
                    ),
                  ),
                ),
              ),

              // Eye toggle icon
              GestureDetector(
                onTap: () => setState(() => _obscure = !_obscure),
                child: Icon(
                  _obscure
                      ? PhosphorIconsLight.eyeSlash
                      : PhosphorIconsLight.eye,
                  size: 18.w,      // <-- Responsive
                  color: const Color(0xFF1E1E1E),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
