import 'package:flutter/material.dart';
import 'package:moadaly/presentation/views/about/about_page.dart';
import 'package:moadaly/presentation/views/bookmark_list_page.dart';
import 'package:moadaly/presentation/views/home_page.dart';

class NavigationLayout extends StatelessWidget {
  const NavigationLayout({required this.child, required this.selectedIndex, super.key});

  final Widget child;
  final int selectedIndex;

  static const HOME_PAGE_INDEX = 0;
  static const BOOKMARK_PAGE_INDEX = 1;
  static const ABOUT_PAGE_INDEX = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        height: kToolbarHeight * 1.2,
        onDestinationSelected: (index) => _navigate(context, index),
        destinations: [
          NavigationDestination(
            label: 'Spécialités',
            icon: Icon(Icons.calculate_outlined),
          ),
          NavigationDestination(
            label: 'Mes Favoris',
            icon: Icon(Icons.bookmark_outline),
          ),
          NavigationDestination(
            label: 'À propos',
            icon: Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
    );
  }

  void _navigate(BuildContext context, int index) {
    if (index == selectedIndex) return;

    final navigator = Navigator.of(context);

    // Define a reusable helper to create an instant transition
    PageRouteBuilder _noAnimation(Widget page) {
      return PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        transitionsBuilder: (context, animation, secondaryAnimation, child) => child,
      );
    }

    switch (index) {
      case HOME_PAGE_INDEX:
        navigator.pushReplacement(_noAnimation(const HomePage()));
        break;
      case BOOKMARK_PAGE_INDEX:
        navigator.pushReplacement(_noAnimation(const BookmarkListPage()));
        break;
      case ABOUT_PAGE_INDEX:
        navigator.pushReplacement(_noAnimation(const AboutPage()));
        break;
      default:
        navigator.pushReplacement(_noAnimation(const HomePage()));
    }
  }
}
