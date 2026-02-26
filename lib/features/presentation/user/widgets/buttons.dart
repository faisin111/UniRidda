import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget textbutton1(Color f,Color b,String t,{required VoidCallback onPressed}) {
  return TextButton(
    onPressed: onPressed,

    style: TextButton.styleFrom(
      backgroundColor: f,
      minimumSize: Size(100, 10),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10),
      ),
    ),
    child: Text(
      t,
      style: GoogleFonts.poppins(
        color: b,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
