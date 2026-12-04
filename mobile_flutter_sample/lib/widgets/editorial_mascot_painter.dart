import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/bitepilot_theme.dart';

enum MascotKind {
  cashRegisterBot,
  chefCopilot,
  foodTruckVan,
  radialShiftClock,
  inventoryOwl,
  deliveryRocket,
}

class EditorialMascot extends StatelessWidget {
  const EditorialMascot({
    super.key,
    required this.kind,
    this.size = 88,
    this.accentColor,
  });

  final MascotKind kind;
  final double size;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: EditorialMascotPainter(
          kind: kind,
          accentColor: accentColor,
        ),
      ),
    );
  }
}

/// Retro-modern rubber-hose / editorial vector cartoon mascot painter.
class EditorialMascotPainter extends CustomPainter {
  EditorialMascotPainter({
    required this.kind,
    this.accentColor,
  });

  final MascotKind kind;
  final Color? accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    canvas.save();
    canvas.scale(s / 100.0, s / 100.0);

    final ink = Paint()
      ..color = BitePilotColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final inkFill = Paint()
      ..color = BitePilotColors.ink
      ..style = PaintingStyle.fill;

    switch (kind) {
      case MascotKind.cashRegisterBot:
        _paintCashRegisterBot(canvas, ink, inkFill);
        break;
      case MascotKind.chefCopilot:
        _paintChefCopilot(canvas, ink, inkFill);
        break;
      case MascotKind.foodTruckVan:
        _paintFoodTruckVan(canvas, ink, inkFill);
        break;
      case MascotKind.radialShiftClock:
        _paintRadialShiftClock(canvas, ink, inkFill);
        break;
      case MascotKind.inventoryOwl:
        _paintInventoryOwl(canvas, ink, inkFill);
        break;
      case MascotKind.deliveryRocket:
        _paintDeliveryRocket(canvas, ink, inkFill);
        break;
    }

    canvas.restore();
  }

  void _paintCashRegisterBot(Canvas canvas, Paint ink, Paint inkFill) {
    final baseColor = accentColor ?? BitePilotColors.butter;
    // Rubber-hose arms
    final armPath = Path()
      ..moveTo(20, 62)
      ..quadraticBezierTo(6, 52, 12, 38)
      ..moveTo(80, 62)
      ..quadraticBezierTo(94, 50, 88, 36);
    canvas.drawPath(armPath, ink);
    // Gloved hands
    for (final pt in [const Offset(12, 36), const Offset(88, 34)]) {
      canvas.drawCircle(pt, 5.5, Paint()..color = BitePilotColors.alabaster);
      canvas.drawCircle(pt, 5.5, ink);
    }
    // Register body
    final body = RRect.fromRectAndRadius(
      const Rect.fromLTWH(20, 34, 60, 48),
      const Radius.circular(12),
    );
    canvas.drawRRect(body, Paint()..color = baseColor);
    canvas.drawRRect(body, ink);
    // Top screen
    final screen = RRect.fromRectAndRadius(
      const Rect.fromLTWH(28, 16, 44, 22),
      const Radius.circular(8),
    );
    canvas.drawRRect(screen, Paint()..color = BitePilotColors.mint);
    canvas.drawRRect(screen, ink);
    // Pie eyes
    _drawPieEye(canvas, const Offset(41, 27), 4.5, ink, inkFill);
    _drawPieEye(canvas, const Offset(59, 27), 4.5, ink, inkFill);
    // Keypad & drawer
    final drawer = RRect.fromRectAndRadius(
      const Rect.fromLTWH(27, 64, 46, 12),
      const Radius.circular(4),
    );
    canvas.drawRRect(drawer, Paint()..color = BitePilotColors.coral);
    canvas.drawRRect(drawer, ink);
    canvas.drawCircle(const Offset(50, 70), 2.5, inkFill);
    // Smile on faceplate
    canvas.drawArc(
      const Rect.fromLTWH(38, 44, 24, 14),
      0.15,
      math.pi - 0.3,
      false,
      ink,
    );
  }

  void _paintChefCopilot(Canvas canvas, Paint ink, Paint inkFill) {
    final coatColor = accentColor ?? BitePilotColors.periwinkle;
    // Chef toque hat
    final hat = Path()
      ..moveTo(30, 34)
      ..cubicTo(22, 18, 38, 8, 50, 14)
      ..cubicTo(62, 8, 78, 18, 70, 34)
      ..close();
    canvas.drawPath(hat, Paint()..color = BitePilotColors.alabaster);
    canvas.drawPath(hat, ink);
    // Head
    final head = RRect.fromRectAndRadius(
      const Rect.fromLTWH(28, 32, 44, 34),
      const Radius.circular(14),
    );
    canvas.drawRRect(head, Paint()..color = BitePilotColors.butter);
    canvas.drawRRect(head, ink);
    // Visor / Eyes
    _drawPieEye(canvas, const Offset(41, 47), 4.5, ink, inkFill);
    _drawPieEye(canvas, const Offset(59, 47), 4.5, ink, inkFill);
    // Mustache / Smile
    canvas.drawArc(
      const Rect.fromLTWH(40, 52, 20, 10),
      0.1,
      math.pi - 0.2,
      false,
      ink,
    );
    // Torso / Coat
    final torso = RRect.fromRectAndRadius(
      const Rect.fromLTWH(24, 66, 52, 24),
      const Radius.circular(12),
    );
    canvas.drawRRect(torso, Paint()..color = coatColor);
    canvas.drawRRect(torso, ink);
    // Antenna / Whisk
    canvas.drawLine(const Offset(50, 12), const Offset(50, 4), ink);
    canvas.drawCircle(const Offset(50, 4), 3, Paint()..color = BitePilotColors.coral);
    canvas.drawCircle(const Offset(50, 4), 3, ink);
  }

  void _paintFoodTruckVan(Canvas canvas, Paint ink, Paint inkFill) {
    final vanColor = accentColor ?? BitePilotColors.coral;
    // Van silhouette
    final van = Path()
      ..moveTo(12, 68)
      ..lineTo(12, 34)
      ..quadraticBezierTo(12, 24, 22, 24)
      ..lineTo(64, 24)
      ..lineTo(82, 42)
      ..lineTo(88, 46)
      ..lineTo(88, 68)
      ..close();
    canvas.drawPath(van, Paint()..color = vanColor);
    canvas.drawPath(van, ink);
    // Serving window
    final win = RRect.fromRectAndRadius(
      const Rect.fromLTWH(20, 32, 34, 20),
      const Radius.circular(5),
    );
    canvas.drawRRect(win, Paint()..color = BitePilotColors.butter);
    canvas.drawRRect(win, ink);
    // Awning stripes
    canvas.drawLine(const Offset(18, 32), const Offset(56, 32), ink);
    // Windshield
    final frontWin = Path()
      ..moveTo(62, 29)
      ..lineTo(76, 42)
      ..lineTo(62, 42)
      ..close();
    canvas.drawPath(frontWin, Paint()..color = BitePilotColors.alabaster);
    canvas.drawPath(frontWin, ink);
    // Wheels
    for (final x in [28.0, 70.0]) {
      canvas.drawCircle(Offset(x, 72), 9, Paint()..color = BitePilotColors.alabaster);
      canvas.drawCircle(Offset(x, 72), 9, ink);
      canvas.drawCircle(Offset(x, 72), 3.5, inkFill);
    }
  }

  void _paintRadialShiftClock(Canvas canvas, Paint ink, Paint inkFill) {
    final dialColor = accentColor ?? BitePilotColors.mint;
    // Clock ears (alarm bells)
    canvas.drawCircle(const Offset(24, 22), 9, Paint()..color = BitePilotColors.coral);
    canvas.drawCircle(const Offset(24, 22), 9, ink);
    canvas.drawCircle(const Offset(76, 22), 9, Paint()..color = BitePilotColors.coral);
    canvas.drawCircle(const Offset(76, 22), 9, ink);
    // Outer ring
    canvas.drawCircle(const Offset(50, 52), 34, Paint()..color = dialColor);
    canvas.drawCircle(const Offset(50, 52), 34, ink);
    // Inner face
    canvas.drawCircle(const Offset(50, 52), 25, Paint()..color = BitePilotColors.alabaster);
    canvas.drawCircle(const Offset(50, 52), 25, ink);
    // Clock hands
    canvas.drawLine(const Offset(50, 52), const Offset(50, 34), ink);
    canvas.drawLine(const Offset(50, 52), const Offset(64, 58), ink);
    canvas.drawCircle(const Offset(50, 52), 3.5, inkFill);
    // Little feet
    canvas.drawLine(const Offset(34, 83), const Offset(28, 92), ink);
    canvas.drawLine(const Offset(66, 83), const Offset(72, 92), ink);
  }

  void _paintInventoryOwl(Canvas canvas, Paint ink, Paint inkFill) {
    final owlColor = accentColor ?? BitePilotColors.periwinkle;
    // Body
    final body = RRect.fromRectAndRadius(
      const Rect.fromLTWH(24, 22, 52, 62),
      const Radius.circular(24),
    );
    canvas.drawRRect(body, Paint()..color = owlColor);
    canvas.drawRRect(body, ink);
    // Belly
    final belly = RRect.fromRectAndRadius(
      const Rect.fromLTWH(34, 52, 32, 28),
      const Radius.circular(14),
    );
    canvas.drawRRect(belly, Paint()..color = BitePilotColors.alabaster);
    canvas.drawRRect(belly, ink);
    // Big round glasses/eyes
    for (final x in [38.0, 62.0]) {
      canvas.drawCircle(Offset(x, 40), 11, Paint()..color = BitePilotColors.butter);
      canvas.drawCircle(Offset(x, 40), 11, ink);
      canvas.drawCircle(Offset(x, 40), 4, inkFill);
    }
    // Beak
    final beak = Path()
      ..moveTo(46, 46)
      ..lineTo(54, 46)
      ..lineTo(50, 54)
      ..close();
    canvas.drawPath(beak, Paint()..color = BitePilotColors.coral);
    canvas.drawPath(beak, ink);
  }

  void _paintDeliveryRocket(Canvas canvas, Paint ink, Paint inkFill) {
    final rocketColor = accentColor ?? BitePilotColors.coral;
    // Flame
    final flame = Path()
      ..moveTo(42, 74)
      ..lineTo(50, 92)
      ..lineTo(58, 74)
      ..close();
    canvas.drawPath(flame, Paint()..color = BitePilotColors.butter);
    canvas.drawPath(flame, ink);
    // Fins
    final leftFin = Path()
      ..moveTo(32, 56)
      ..lineTo(18, 74)
      ..lineTo(34, 70)
      ..close();
    final rightFin = Path()
      ..moveTo(68, 56)
      ..lineTo(82, 74)
      ..lineTo(66, 70)
      ..close();
    canvas.drawPath(leftFin, Paint()..color = BitePilotColors.periwinkle);
    canvas.drawPath(leftFin, ink);
    canvas.drawPath(rightFin, Paint()..color = BitePilotColors.periwinkle);
    canvas.drawPath(rightFin, ink);
    // Rocket hull
    final hull = Path()
      ..moveTo(50, 12)
      ..quadraticBezierTo(72, 34, 66, 74)
      ..lineTo(34, 74)
      ..quadraticBezierTo(28, 34, 50, 12)
      ..close();
    canvas.drawPath(hull, Paint()..color = rocketColor);
    canvas.drawPath(hull, ink);
    // Porthole
    canvas.drawCircle(const Offset(50, 44), 10, Paint()..color = BitePilotColors.mint);
    canvas.drawCircle(const Offset(50, 44), 10, ink);
    canvas.drawCircle(const Offset(50, 44), 4, inkFill);
  }

  void _drawPieEye(
    Canvas canvas,
    Offset center,
    double radius,
    Paint ink,
    Paint inkFill,
  ) {
    canvas.drawCircle(center, radius, Paint()..color = BitePilotColors.alabaster);
    canvas.drawCircle(center, radius, ink);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.65),
      0.4,
      math.pi * 1.45,
      true,
      inkFill,
    );
  }

  @override
  bool shouldRepaint(covariant EditorialMascotPainter oldDelegate) {
    return oldDelegate.kind != kind || oldDelegate.accentColor != accentColor;
  }
}
