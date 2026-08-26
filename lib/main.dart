import 'package:flutter/material.dart';
import 'screens/splash.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatefulWidget {
  const MeuApp({super.key});

  @override
  State<MeuApp> createState() => _MeuAppState();
}

class _MeuAppState extends State<MeuApp> {
  bool temaEscuro = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Abastecimentos',

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),

      themeMode: temaEscuro
          ? ThemeMode.dark
          : ThemeMode.light,

      home: SplashScreen(
        temaEscuro: temaEscuro,
        mudarTema: (valor) {
          setState(() {
            temaEscuro = valor;
          });
        },
      ),
    );
  }
}