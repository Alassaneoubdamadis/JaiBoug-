import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme.dart';
import '../widgets/brand_mark.dart';
import 'home_screen.dart';

/// Onboarding court style Yango : 1 écran utile + permission.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _continue(BuildContext context, {bool askGps = true}) async {
    if (askGps) {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (enabled) {
        var p = await Geolocator.checkPermission();
        if (p == LocationPermission.denied) {
          p = await Geolocator.requestPermission();
        }
      }
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandMark(size: 36),
              const Spacer(),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: JaiTheme.blue50,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.my_location_rounded,
                  color: JaiTheme.blue900,
                  size: 34,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Pour te guider,\non a besoin de ta position.',
                style: GoogleFonts.dmSans(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Comme sur Yango : tu dis où tu vas, on te propose le trajet, puis on t’accompagne jusqu’à l’arrivée.',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  height: 1.45,
                  color: JaiTheme.muted,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: () => _continue(context, askGps: true),
                  child: const Text('Autoriser et continuer'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: TextButton(
                  onPressed: () => _continue(context, askGps: false),
                  child: Text(
                    'Plus tard',
                    style: GoogleFonts.dmSans(
                      color: JaiTheme.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
