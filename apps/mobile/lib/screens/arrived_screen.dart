import 'package:flutter/material.dart';

import '../theme.dart';
import 'home_screen.dart';

class ArrivedScreen extends StatelessWidget {
  const ArrivedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '✓',
                style: TextStyle(fontSize: 48, color: JaiTheme.green600),
              ),
              const SizedBox(height: 12),
              const Text(
                'Tu es arrivé.',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (_) => false,
                  );
                },
                child: const Text('Nouveau trajet'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
