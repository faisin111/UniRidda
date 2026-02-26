import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_nav_bar/google_nav_bar.dart';


import 'package:uniridda/features/presentation/user/view/home.dart';
import 'package:uniridda/features/presentation/user/view/profile.dart';
import 'package:uniridda/features/presentation/user/view/search.dart';


class NavigationBarBottom extends ConsumerStatefulWidget {
  const NavigationBarBottom({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NavigationBarState();
}

class _NavigationBarState extends ConsumerState<NavigationBarBottom> {
  final PageController _page = PageController();
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: PageView(
        controller: _page,
        onPageChanged: (index) {
          setState(() {
            _index = index;
          });
        },
        children: [Home(), Search(), Profile()],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 55, vertical: 8),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: const Color.fromARGB(255, 17, 251, 255),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: GNav(
                rippleColor: Colors.blue.shade100,
                hoverColor: const Color.fromARGB(255, 0, 192, 196),
                gap: 8,
                activeColor: const Color.fromARGB(255, 0, 0, 0),
                iconSize: 24,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),
                duration: const Duration(milliseconds: 400),
             
                tabBackgroundGradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 0, 139, 142),
                    const Color.fromARGB(255, 255, 255, 255),
                  ],
                ),
                color: const Color.fromARGB(255, 0, 0, 0),
                selectedIndex: _index,
                onTabChange: (index) {
                  _page.animateToPage(
                    index,
                    duration: Duration(microseconds: 300),
                    curve: Curves.elasticInOut,
                  );
                },
                tabs: const [
                  GButton(icon: Icons.home, text: 'Home'),
                  GButton(icon: Icons.search, text: 'Search'),
                  GButton(icon: Icons.person, text: 'Profile'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
