import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class PasswordTextFormField extends StatefulWidget {
  final String label;                 // <-- NEW
  final String hintText;
  final TextEditingController? controller;

  const PasswordTextFormField({
    super.key,
    required this.label,              // <-- NEW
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

    // Border logic: black if text, gray if empty
    Color borderColor = hasText
        ? const Color(0xFF1E1E1E)
        : const Color(0xFFB2B2B2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ---------- Label Text ----------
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

        // ---------- Password Text Field ----------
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
                  obscureText: _obscure,
                  focusNode: _focusNode,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    height: 1.4,
                    color: Color(0xFF1E1E1E),
                  ),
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

              // ---------- Eye Toggle ----------
              GestureDetector(
                onTap: () => setState(() => _obscure = !_obscure),
                child: Icon(
                  _obscure
                      ? PhosphorIconsLight.eyeSlash
                      : PhosphorIconsLight.eye,
                  size: 18,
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
