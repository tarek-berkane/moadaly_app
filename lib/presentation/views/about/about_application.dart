import 'package:flutter/material.dart';

class AboutApplication extends StatelessWidget {
  const AboutApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("À propos de l'application"),
        elevation: 0.5,
        shadowColor: Colors.grey,
      ),
    );
  }
}
