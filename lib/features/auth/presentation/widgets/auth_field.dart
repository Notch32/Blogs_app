import 'package:flutter/material.dart';

class AuthField extends StatelessWidget {
  final String hintText;
  final TextEditingController textEditingController;
  const AuthField({
    super.key,
    required this.hintText,
    required this.textEditingController,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.isEmpty) {
          return "$hintText Is Missing";
        }
        return null;
      },
      controller: textEditingController,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.only(
          top: 20.0,
          left: 16.0,
          bottom: 20.0,
        ),
        hintText: hintText,
      ),
    );
  }
}
