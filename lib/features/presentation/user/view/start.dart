import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Start extends StatelessWidget {
  const Start({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/riders 2.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 450,
              decoration: BoxDecoration(
                color: const Color.fromARGB(0, 255, 255, 255),
              ),
            ),
            Container(
              width: double.infinity,
              height: 352,
              decoration: BoxDecoration(
                color: Colors.white,
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 0, 0, 0),
                    const Color.fromARGB(210, 0, 0, 0),
                    const Color.fromARGB(0, 0, 0, 0),
                  ],
                  begin: AlignmentGeometry.bottomCenter,
                  end: AlignmentGeometry.topCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(height: 85),
                  Column(
                    children: [
                      Text(
                        'UniRidda connects bike riders to explore',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        'places,create   clubs, and enjoy rides',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        'together safely and socially.',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    child: Container(
                      width: 245,
                      height: 55,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 0, 251, 255),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: 55),
                          Text(
                            "Let's Start",
                            style: GoogleFonts.afacad(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.black
                            ),
                          ),
                          SizedBox(width: 40),
                          Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: Image.asset(
                                'assets/start icon.png',
                                width: 30,
                              ),
                            ),
                          ),
                          SizedBox(width: 4),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
