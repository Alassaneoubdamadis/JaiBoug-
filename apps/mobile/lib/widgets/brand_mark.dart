import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.size = 40,
    this.showWordmark = true,
    this.light = false,
  });

  final double size;
  final bool showWordmark;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final fg = light ? Colors.white : JaiTheme.blue900;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: light
                  ? const [Color(0xFF1A56C4), Color(0xFF0B3D91)]
                  : const [Color(0xFF1A56C4), Color(0xFF0B3D91)],
            ),
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: JaiTheme.blue900.withValues(alpha: 0.18),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: CustomPaint(painter: _PinPainter()),
        ),
        if (showWordmark) ...[
          SizedBox(width: size * 0.28),
          Text(
            'JaiBougé',
            style: GoogleFonts.dmSans(
              color: fg,
              fontWeight: FontWeight.w800,
              fontSize: size * 0.55,
              letterSpacing: -0.4,
            ),
          ),
        ],
      ],
    );
  }
}

class _PinPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final cx = size.width * 0.5;
    final cy = size.height * 0.42;
    final r = size.width * 0.16;
    canvas.drawCircle(Offset(cx, cy), r, paint);
    final path = Path()
      ..moveTo(cx - r * 0.95, cy + r * 0.2)
      ..quadraticBezierTo(cx, size.height * 0.82, cx, size.height * 0.82)
      ..quadraticBezierTo(cx, size.height * 0.82, cx + r * 0.95, cy + r * 0.2)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
