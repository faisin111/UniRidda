import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget follo() {
  return SizedBox(
    height: 55,
    child: Column(
      children: [
        Text(
          'followers',
          style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500),
        ),
        Text(
          '256k',
          style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );
}
