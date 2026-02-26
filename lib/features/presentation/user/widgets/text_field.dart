import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget textFieldAll(
  String labelText,
  IconData suffix,
  bool v,
  TextEditingController controller,
  String? Function(String?)? validator,
) {
  return Container(
    width: 210,
    height: 45,
    decoration: BoxDecoration(
      color: Colors.black,
      borderRadius: BorderRadius.circular(10),
    ),

    child: TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
    
        hintText: labelText,
        helperStyle: GoogleFonts.poppins(),
        suffixIcon: v == false
            ? null
            : IconButton(onPressed: () {}, icon: Icon(Icons.visibility)),
        prefixIcon: Icon(
          suffix,
          color: const Color.fromARGB(255, 17, 251, 255),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
  );
}
