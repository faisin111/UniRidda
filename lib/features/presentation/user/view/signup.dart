import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uniridda/core/validation/form.dart';
import 'package:uniridda/features/presentation/provider/auth_provider.dart';
import 'package:uniridda/features/presentation/user/widgets/circle_animation.dart';
import 'package:uniridda/features/presentation/user/widgets/snack_bar.dart';
import 'package:uniridda/features/presentation/user/widgets/text_field.dart';

class Signup extends ConsumerStatefulWidget {
  const Signup({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignupState();
}

class _SignupState extends ConsumerState<Signup> {
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final authKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _username.clear();
    _email.clear();
    _password.clear();
    super.dispose();
  }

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
              const Color.fromARGB(255, 0, 0, 0),
              const Color.fromARGB(255, 0, 0, 0),
              const Color.fromARGB(255, 0, 251, 255),
              const Color.fromARGB(255, 17, 251, 255),
            ],
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 130,
              right: 0,
              child: Container(
                width: 300,
                height: 520,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 0, 109, 111),

                      const Color.fromARGB(255, 17, 251, 255),
                      const Color.fromARGB(255, 17, 251, 255),
                    ],
                    begin: AlignmentGeometry.topCenter,
                    end: AlignmentGeometry.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(150),
                    bottomLeft: Radius.circular(150),
                  ),
                ),
                child: Form(
                  key: authKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                    children: [
                      SizedBox(height: 20),
                      Text(
                        'Sign Up',
                        style: GoogleFonts.afacad(
                          fontSize: 37,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                      textFieldAll('Username', Icons.person, _username, (
                        value,
                      ) {
                        return valid.checkName(value);
                      }, ref),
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
                            final check = await auth.signup(
                              _username.text,
                              _email.text,
                              _password.text,
                            );
                            if (check == 'Successfull') {
                              showSnackbar(
                                context,
                                check,
                                const Color.fromARGB(255, 0, 150, 5),
                              );
                              Navigator.pushNamed(context, '/login');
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
                                    'Create account',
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

                          final check = await auth.googleSignup();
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
                            const Color.fromARGB(255, 0, 150, 5),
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
                            'Already have an account?',
                            style: GoogleFonts.poppins(
                              color: const Color.fromARGB(255, 0, 0, 0),
                              fontSize: 8,
                            ),
                          ),
                          SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/login');
                            },
                            child: Text(
                              'Login',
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
              top: 580,
              right: 52,
              child:CircleAnimation(width:180,speed: 6,),
            ),
          ],
        ),
      ),
    );
  }
}
