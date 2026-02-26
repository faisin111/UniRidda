import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uniridda/features/presentation/provider/auth_provider.dart';
import 'package:uniridda/features/presentation/user/widgets/buttons.dart';
import 'package:uniridda/features/presentation/user/widgets/profile_commons.dart';
import 'package:uniridda/features/presentation/user/widgets/snack_bar.dart';
import 'package:uniridda/features/presentation/user/widgets/texts.dart';

class Profile extends ConsumerWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.black,

      drawer: Drawer(
        backgroundColor: Colors.black,
        child: Column(
          children: [
            DrawerHeader(child: CircleAvatar(radius: 50)),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              trailing: Icon(Icons.arrow_back),
              onTap: () async {
                final auth = ref.watch(authProvider.notifier);
                final user = await auth.logout();
                if (user == 'Successfull') {
                  showSnackbar(
                    context,
                    user,
                    const Color.fromARGB(255, 2, 139, 6),
                  );
                  Navigator.pushNamed(context, '/login');
                  return;
                }
                showSnackbar(context, user, Colors.black);
              },
            ),
          ],
        ),
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, inner) => [
          SliverAppBar(
            floating: true,
            snap: true,
            pinned: false,
            backgroundColor: Colors.black,
            title: Text(
              'azad_sajeev',
              style: GoogleFonts.poppins(fontSize: 15),
            ),
            centerTitle: true,
          ),
        ],
        body: ListView(
          children: [
            Align(
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 17, 251, 255),
                      const Color.fromARGB(255, 0, 150, 152),
                    ],
                    begin: AlignmentGeometry.topCenter,
                    end: AlignmentGeometry.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 130,
                      height: 250,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          follo(),
                          follo(),
                          follo(),
                          textbutton1(
                            const Color.fromARGB(255, 17, 251, 255),
                            const Color.fromARGB(255, 0, 0, 0),
                            'follow',
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 110,
                      height: 250,
                      child: Column(
                        children: [
                          CircleAvatar(radius: 40),
                          Text(
                            'Faisin S',
                            style: GoogleFonts.poppins(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          text1('azad_sajeev'),
                          Text(
                            'Bike Model',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: const Color.fromARGB(255, 255, 255, 255),
                            ),
                          ),
                          text1('XPulse-130'),
                          text2('230 Posts'),
                          textbutton1(
                            Colors.black,
                            const Color.fromARGB(255, 17, 251, 255),
                            'Message',
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
