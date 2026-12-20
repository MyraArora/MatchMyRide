import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constant.dart';






Widget rectangularTextField({
  required String label,
  double? width,
  Widget? prefixIcon,
  bool? obscureText = false,
  bool? autofocus = false,
  TextEditingController? controller,
  TextInputType? keyboardType,
  int? maxLines = 1,
  Widget? suffixIcon,
  int? maxLength,
  int? minLines,
  List<TextInputFormatter>? inputFormatters,
  bool readOnly = false,
  void Function(String)? onChanged,
  VoidCallback? onTap,
  String obscuringCharacter = '•',
  String? Function(String?)? validator,
  TextAlign textAlign = TextAlign. start,
  Iterable<String>? autofillHints,
  String hintText = "",
}) {
  return Align(
    alignment: Alignment.center,
    child: SizedBox(
      width: width,
      child: TextFormField(
        textAlign: textAlign,
        obscureText: obscureText!,
        obscuringCharacter: obscuringCharacter,
        onTap: onTap,
        autocorrect: false,
        readOnly: readOnly,
        autofillHints: autofillHints,
        maxLength: maxLength,
        cursorColor: primaryColor,
        cursorHeight: 22,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        cursorOpacityAnimates: false,
        controller: controller,
        onChanged: onChanged,
        autofocus: autofocus!,
        maxLines: maxLines,
        minLines: minLines,
        validator: validator,
        style: const TextStyle(
          fontSize: 16,
          color: black,
        ),
        onTapOutside: (value) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
          isDense: false,
          counterText: '',
          fillColor: canvasColor,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 14,
            color: black.withOpacity(0.6),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: black.withOpacity(0.8),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: black,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: red,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: red,
              width: 1,
            ),
          ),
          label: hintText.isEmpty ? Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              color: black,
            ),
          ) : null,
        ),
      ),
    ),
  );
}
