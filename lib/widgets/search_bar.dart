import 'package:flutter/material.dart';

class AppSearchBar extends StatelessWidget {
  final TextEditingController controller ;
  final ValueChanged<String>onChanged;
  final String hintText;

  const AppSearchBar({
    Key?key,
    required this.controller,
    required this.onChanged,
    this.hintText ="Search",
    }):super(key:key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        prefixIcon: Icon(
          Icons.search,
          color:Colors.grey[700],
        ),
        hintText: hintText,
        filled: true,
        fillColor: const Color.fromARGB(155, 206, 205, 205),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 12,horizontal: 16),
        )
      );
  }
}