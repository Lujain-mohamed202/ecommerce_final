import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController Controller;
  final IconData icon;
  final String label;
  final bool obscure;

  const new({
    super.key,
    required this.Controller,
    required this.icon,
    required this.label,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: TextFormField(
        controller: Controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'required';
          } else if (label == "Email" && !value.contains("@")) {
            return 'value must contain @';
          } else if (label == "Password" && value.length < 8) {
            return 'length must be more that 8';
          }
          return null;
        },
        obscureText: obscure,
        decoration: InputDecoration(label: Text(label), prefixIcon: Icon(icon)),
      ),
    );
  }
}
