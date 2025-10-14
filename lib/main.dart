import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'package:splash_master/splash_master.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SplashMaster.initialize();
  runApp(
    MaterialApp(
      home: SplashMaster.lottie(source: AssetSource('assets/animations/animacion.json'), // <--- CAMBIA 'tu_animacion.json'

        // 2. El parámetro 'nextScreen' que es súper importante.
        //    Le dice a la app a qué pantalla ir después del splash.
        nextScreen: const MyApp(), ),  // use for lottie
    ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
          ).primaryContainer,
        ),
        textTheme: const TextTheme(
          titleMedium: TextStyle(fontFamily: 'Chewy', fontSize: 20),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}
