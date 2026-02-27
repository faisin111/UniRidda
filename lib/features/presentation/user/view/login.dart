import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uniridda/core/validation/form.dart';
import 'package:uniridda/features/presentation/provider/auth_provider.dart';
import 'package:uniridda/features/presentation/user/widgets/circle_animation.dart';
import 'package:uniridda/features/presentation/user/widgets/snack_bar.dart';
import 'package:uniridda/features/presentation/user/widgets/text_field.dart';

class Login extends ConsumerStatefulWidget {
  const Login({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginState();
}

class _LoginState extends ConsumerState<Login> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final authKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(authProvider);
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 17, 251, 255),
              const Color.fromARGB(255, 0, 251, 255),

              const Color.fromARGB(255, 0, 0, 0),
              const Color.fromARGB(255, 0, 0, 0),
            ],
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 190,
              child: Container(
                width: 300,
                height: 450,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 17, 251, 255),

                      const Color.fromARGB(255, 17, 251, 255),
                      const Color.fromARGB(255, 0, 109, 111),
                    ],
                    begin: AlignmentGeometry.topCenter,
                    end: AlignmentGeometry.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(150),
                    bottomRight: Radius.circular(150),
                  ),
                ),
                child: Form(
                  key: authKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                    children: [
                      SizedBox(height: 20),
                      Text(
                        'Log In',
                        style: GoogleFonts.afacad(
                          fontSize: 37,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                      textFieldAll('E-Mail', Icons.email, _email, (value) {
                        return valid.checkEmail(value);
                      }, ref),
                      textFieldAll('Password', Icons.password, _password, (
                        value,
                      ) {
                        return valid.checkPassword(value);
                      }, ref),
                      GestureDetector(
                        onTap: () async {
                          final auth = ref.watch(authProvider.notifier);
                          if (authKey.currentState!.validate()) {
                            final check = await auth.login(
                              _email.text,
                              _password.text,
                            );
                            if (check == 'Successfull') {
                              final user = await auth.currentUser();
                              showSnackbar(
                                context,
                                check,
                                const Color.fromARGB(255, 0, 150, 5),
                              );
                              if (user!.role == 'user') {
                                Navigator.pushNamed(context, '/');
                                return;
                              }
                              Navigator.pushNamed(context, '/admin');
                              return;
                            }
                            showSnackbar(
                              context,
                              check,
                              const Color.fromARGB(255, 255, 0, 0),
                            );
                          }
                        },
                        child: Container(
                          width: 210,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Center(
                            child: loading
                                ?CircleAnimation(width:30,speed: 2,)
                                : Text(
                                    'Log In',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                          ),
                        ),
                      ),

                      Row(
                        children: [
                          SizedBox(width: 57),
                          Container(width: 82, height: 1, color: Colors.black),
                          SizedBox(width: 3),
                          Text('or', style: TextStyle(color: Colors.black)),
                          SizedBox(width: 3),
                          Container(width: 82, height: 1, color: Colors.black),
                        ],
                      ),
                      GestureDetector(
                        onTap: () async {
                          final auth = ref.watch(authProvider.notifier);

                          final check = await auth.googleLogin();
                          if (check == 'Successfull') {
                            showSnackbar(
                              context,
                              check,
                              const Color.fromARGB(255, 0, 150, 5),
                            );
                            Navigator.pushNamed(context, '/bottom');
                            return;
                          }
                          showSnackbar(
                            context,
                            check,
                            const Color.fromARGB(255, 150, 0, 0),
                          );
                        },
                        child: Container(
                          width: 210,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset(
                                  'assets/googleIcon.webp',
                                  width: 25,
                                ),
                                Text(
                                  'continue with google',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          SizedBox(width: 60),
                          Text(
                            "Don't have an account",
                            style: GoogleFonts.poppins(
                              color: const Color.fromARGB(255, 0, 0, 0),
                              fontSize: 8,
                            ),
                          ),
                          SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/signup');
                            },
                            child: Text(
                              'Sign up',
                              style: GoogleFonts.poppins(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                fontSize: 8,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 80,
              right: 15,
              child: CircleAnimation(width:180,speed: 6,),
            ),
          ],
        ),
      ),
    );
  }
}
