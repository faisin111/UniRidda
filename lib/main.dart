import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uniridda/features/data/models/auth_model.dart';
import 'package:uniridda/features/data/repositories/auth_impl.dart';

import 'package:uniridda/features/presentation/admin/view/dashoard.dart';
import 'package:uniridda/features/presentation/user/view/Navigation_bar.dart';
import 'package:uniridda/features/presentation/user/view/login.dart';
import 'package:uniridda/features/presentation/user/view/signup.dart';
import 'package:uniridda/features/presentation/user/view/start.dart';
import 'package:uniridda/firebase_options.dart';

final url = dotenv.env['SUPABASE_URL']!;
final key = dotenv.env['SUPABASE_ANON_KEY']!;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(anonKey: key, url: url);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<String> user() async {
    final auth = AuthImpl();
    final user = await auth.currentUser();
    return user!.role;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) {
          return FutureBuilder(
            future: user(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Shimmer.fromColors(
                  baseColor: const Color.fromARGB(255, 0, 0, 0),
                  highlightColor: const Color.fromARGB(255, 57, 57, 57),
                  child: Container(
                    height: 100,
                    width: double.infinity,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                );
              } else if (!snapshot.hasData) {
                return Start();
              } else {
                final q = snapshot.data;
                if (q == 'user') {
                  return NavigationBarBottom();
                } else {
                  return Dashoard();
                }
              }
            },
          );
        },
        '/bottom': (context) => NavigationBarBottom(),
        '/login': (context) => Login(),
        '/signup': (context) => Signup(),
        '/admin': (context) => Dashoard(),
      },
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
    );
  }
}
