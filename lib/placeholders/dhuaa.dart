import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextFormField extends StatefulWidget {
  final String label;               // <-- NEW
  final String hintText;
  final String? svgPath;
  final TextEditingController? controller;

  const CustomTextFormField({
    super.key,
    required this.label,            // <-- NEW
    required this.hintText,
    this.svgPath,
    this.controller,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late final TextEditingController _controller;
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

    Color borderColor = hasText
        ? const Color(0xFF1E1E1E)
        : const Color(0xFFB2B2B2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E1E1E),
          ),
        ),

        const SizedBox(height: 6),

        Container(
          width: 320,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _controller,
                  focusNode: _focusNode,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: widget.hintText,
                    hintStyle: const TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      height: 1.4,
                      color: Color(0xFF757575),
                    ),
                  ),
                ),
              ),

              if (widget.svgPath != null)
                SvgPicture.asset(
                  widget.svgPath!,
                  width: 16,
                  height: 16,
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF1E1E1E),
                    BlendMode.srcIn,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
