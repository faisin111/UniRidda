import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget text1(String t) {
  return Text(t, style: GoogleFonts.poppins(fontSize: 10, color: const Color.fromARGB(255, 108, 108, 108)));
}

Widget text2(String t) {
  return Text(
    t,
    style: GoogleFonts.poppins(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: const Color.fromARGB(255, 255, 255, 255),
    ),
  );
}
