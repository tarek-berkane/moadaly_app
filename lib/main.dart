import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moadaly/app/app_di.dart';
import 'package:moadaly/app/block_wrapper.dart';
import 'package:moadaly/app/repo_wrapper.dart';
import 'package:moadaly/presentation/views/boot_page.dart';
import 'package:moadaly/utils/observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDi.register();
  Bloc.observer = CustomBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryWrapper(
      child: BlockWrapper(
        child: MaterialApp(
          title: 'Moadaly',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: GoogleFonts.poppins().fontFamily,
            colorScheme: .fromSeed(seedColor: Colors.blue),
          ),
          home: BootPage(),
        ),
      ),
    );
  }
}
