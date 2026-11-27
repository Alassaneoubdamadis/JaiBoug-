import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/route_models.dart';
import '../theme.dart';
import 'guidance_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.option});

  final RouteOption option;

  @override
  Widget build(BuildContext context) {
    final isWarn = option.badge == 'à confirmer';
    final minutes = (option.durationS / 60).round();
    return Scaffold(
      backgroundColor: JaiTheme.surface,
      appBar: AppBar(title: Text(option.label)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: JaiTheme.line),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '~$minutes min · ${option.transfers} correspondance(s)',
                    style: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: isWarn ? JaiTheme.warnBg : const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    option.badge.isEmpty ? 'fiable' : option.badge,
                    style: GoogleFonts.dmSans(
                      color: isWarn ? JaiTheme.orange700 : JaiTheme.green600,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...option.steps.map((s) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: JaiTheme.blue50,
                    child: Text(
                      '${s.index}',
                      style: GoogleFonts.dmSans(
                        color: JaiTheme.blue900,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.nowTitle,
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        if (s.line != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            s.line!,
                            style: GoogleFonts.dmSans(color: JaiTheme.muted),
                          ),
                        ],
                        if (s.cues != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            'Indices : ${s.cues}',
                            style: GoogleFonts.dmSans(height: 1.35),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GuidanceScreen(option: option),
                ),
              );
            },
            child: const Text('C’est parti'),
          ),
        ),
      ),
    );
  }
}
