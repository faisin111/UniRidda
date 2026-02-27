import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uniridda/features/presentation/provider/auth_provider.dart';

Widget textFieldAll(
  String labelText,
  IconData suffix,

  TextEditingController controller,
  String? Function(String?)? validator,
  WidgetRef ref,
) {
  final v = ref.watch(visibleProvider);
  return Container(
    width: 210,
    height: 50,
    decoration: BoxDecoration(
      color: Colors.black,
      borderRadius: BorderRadius.circular(10),
    ),

    child: TextFormField(
      controller: controller,
      validator: validator,
      obscureText: labelText == 'Password' ? v : false,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(10),
        hintText: labelText,
        hintStyle: GoogleFonts.poppins(color: Colors.white),
        helperStyle: GoogleFonts.poppins(),
        suffixIcon: labelText != 'Password'
            ? null
            : v == false
            ? IconButton(
                onPressed: () {
                  ref.read(visibleProvider.notifier).state = !v;
                },
                icon: Icon(Icons.visibility, color: Colors.white),
              )
            : IconButton(
                onPressed: () {
                  ref.read(visibleProvider.notifier).state = !v;
                },
                icon: Icon(Icons.visibility_off, color: Colors.white),
              ),
        prefixIcon: Icon(
          suffix,
          color: const Color.fromARGB(255, 17, 251, 255),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10),
        ),
        errorStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: Color.fromARGB(255, 255, 255, 255),
        ),
      ),
    ),
  );
}
