import 'package:flutter/material.dart';
import 'home.dart';

class SplashScreen extends StatelessWidget {
  final bool temaEscuro;
  final Function(bool) mudarTema;

  const SplashScreen({
    super.key,
    required this.temaEscuro,
    required this.mudarTema,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 8),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 110,
                height: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFB71C1C)),
                ),
                child: const Icon(Icons.local_gas_station, size: 55),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Tema escuro', style: TextStyle(fontSize: 16)),

                  Switch(
                    value: temaEscuro,
                    onChanged: mudarTema,
                    activeColor: const Color(0xFFB71C1C),
                    activeTrackColor: const Color(0xFFFFCDD2),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: 135,
                height: 45,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFB71C1C),
                    side: const BorderSide(color: Color(0xFFB71C1C)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  child: const Text('Entrar', style: TextStyle(fontSize: 17)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
