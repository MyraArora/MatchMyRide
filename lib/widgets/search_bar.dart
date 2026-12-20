import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constant.dart';






Widget searchBar({
  required String hintText,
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
          filled: true,
          contentPadding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
          isDense: false,
          counterText: '',
          fillColor: white,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Colors.transparent,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Colors.transparent,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Colors.transparent,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Colors.transparent,
              width: 1,
            ),
          ),
          hintText: hintText,
          hintStyle: const TextStyle(
            fontSize: 15,
            color: black,
          ),
        ),
      ),
    ),
  );
}
