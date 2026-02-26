import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uniridda/features/presentation/provider/auth_provider.dart';
import 'package:uniridda/features/presentation/user/widgets/snack_bar.dart';

class Dashoard extends ConsumerWidget {
  const Dashoard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          'Dashboard',
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 13),
        ),
      ),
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
      body: ListView(children: []),
    );
  }
}
