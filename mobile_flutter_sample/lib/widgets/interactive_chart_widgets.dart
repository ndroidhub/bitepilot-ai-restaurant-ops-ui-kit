import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/bitepilot_theme.dart';

/// Hatched pill bar chart matching the Coral Revenue reference screen.
class StackedRevenueBarChart extends StatefulWidget {
  const StackedRevenueBarChart({
    super.key,
    this.values = const [14200, 21150.88, 16850, 13400, 17900, 20450, 15120],
    this.labels = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
    this.height = 158,
    this.onCoralBackground = false,
  });

  final List<double> values;
  final List<String> labels;
  final double height;
  final bool onCoralBackground;

  @override
  State<StackedRevenueBarChart> createState() => _StackedRevenueBarChartState();
}

class _StackedRevenueBarChartState extends State<StackedRevenueBarChart> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final maxVal = widget.values.reduce(math.max);
    final selectedVal = widget.values[_selectedIndex];
    final labelColor = widget.onCoralBackground ? BitePilotColors.ink : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: Container(
              key: ValueKey(_selectedIndex),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: BitePilotColors.ink,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '\$${selectedVal.toStringAsFixed(2)}',
                style: BitePilotTypography.mono(
                  context,
                  size: 12,
                  color: BitePilotColors.alabaster,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: widget.height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(widget.values.length, (i) {
              final ratio = widget.values[i] / maxVal;
              final isSelected = i == _selectedIndex;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedIndex = i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.35, end: ratio),
                              duration: Duration(milliseconds: 350 + (i * 45)),
                              curve: Curves.easeOutCubic,
                              builder: (context, animRatio, _) {
                                final barH = math.max(24.0, (widget.height - 32) * animRatio);
                                return Container(
                                  height: barH,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? BitePilotColors.butter
                                        : (widget.onCoralBackground
                                            ? BitePilotColors.coralSoft
                                            : BitePilotColors.periwinkle.withValues(alpha: 0.85)),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: BitePilotColors.ink,
                                      width: isSelected ? 1.8 : 1.2,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: CustomPaint(
                                      painter: _HatchedBarPainter(
                                        stripeColor: isSelected
                                            ? BitePilotColors.ink.withValues(alpha: 0.14)
                                            : BitePilotColors.alabaster.withValues(alpha: 0.25),
                                      ),
                                      child: const SizedBox.expand(),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(
                            color: isSelected ? BitePilotColors.ink : Colors.transparent,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            widget.labels[i],
                            style: BitePilotTypography.mono(
                              context,
                              size: 9.5,
                              color: isSelected ? BitePilotColors.alabaster : labelColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _HatchedBarPainter extends CustomPainter {
  _HatchedBarPainter({required this.stripeColor});
  final Color stripeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = stripeColor
      ..strokeWidth = 1.6;
    for (double y = -size.width; y < size.height + size.width; y += 7) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + size.width * 0.6), p);
    }
  }

  @override
  bool shouldRepaint(covariant _HatchedBarPainter oldDelegate) => false;
}

/// Wavy mountain capacity area chart matching the Periwinkle Venue Capacity reference.
class WavyCapacityAreaChart extends StatefulWidget {
  const WavyCapacityAreaChart({
    super.key,
    this.points = const [0.78, 0.82, 0.91, 0.88, 0.65, 0.72, 0.70],
    this.times = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
    this.height = 112,
    this.onPeriwinkle = false,
  });

  final List<double> points;
  final List<String> times;
  final double height;
  final bool onPeriwinkle;

  @override
  State<WavyCapacityAreaChart> createState() => _WavyCapacityAreaChartState();
}

class _WavyCapacityAreaChartState extends State<WavyCapacityAreaChart> {
  int _activeNode = 2;

  @override
  Widget build(BuildContext context) {
    final fg = widget.onPeriwinkle ? BitePilotColors.alabaster : null;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(widget.times.length, (i) {
            final selected = i == _activeNode;
            return GestureDetector(
              onTap: () => setState(() => _activeNode = i),
              child: Column(
                children: [
                  Text(
                    widget.times[i],
                    style: BitePilotTypography.mono(context, size: 9, color: fg),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                    decoration: BoxDecoration(
                      color: selected
                          ? BitePilotColors.ink
                          : (widget.onPeriwinkle
                              ? BitePilotColors.alabaster.withValues(alpha: 0.22)
                              : BitePilotColors.alabaster),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selected ? BitePilotColors.butter : BitePilotColors.ink,
                        width: 1.2,
                      ),
                    ),
                    child: Text(
                      '${(widget.points[i] * 100).round()}%',
                      style: BitePilotTypography.mono(
                        context,
                        size: 8.5,
                        color: selected
                            ? BitePilotColors.alabaster
                            : (widget.onPeriwinkle ? BitePilotColors.alabaster : BitePilotColors.ink),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: widget.height,
          width: double.infinity,
          child: CustomPaint(
            painter: _WavyAreaPainter(
              points: widget.points,
              activeIndex: _activeNode,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 12,
          children: [
            _legendDot(context, BitePilotColors.coral, 'Astoria', fg),
            _legendDot(context, BitePilotColors.butter, 'Long Island City', fg),
            _legendDot(context, BitePilotColors.mint, 'Rego Park', fg),
          ],
        ),
      ],
    );
  }

  Widget _legendDot(BuildContext context, Color c, String label, Color? fg) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: BitePilotTypography.body(context, size: 10, color: fg)),
      ],
    );
  }
}

class _WavyAreaPainter extends CustomPainter {
  _WavyAreaPainter({required this.points, required this.activeIndex});

  final List<double> points;
  final int activeIndex;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final dx = size.width / (points.length - 1);
    final coords = List.generate(
      points.length,
      (i) => Offset(i * dx, size.height - (points[i] * (size.height - 22)) - 10),
    );

    final line = Path()..moveTo(coords.first.dx, coords.first.dy);
    for (int i = 0; i < coords.length - 1; i++) {
      final midX = (coords[i].dx + coords[i + 1].dx) / 2;
      line.cubicTo(
        midX,
        coords[i].dy,
        midX,
        coords[i + 1].dy,
        coords[i + 1].dx,
        coords[i + 1].dy,
      );
    }

    final area = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(area, Paint()..color = BitePilotColors.coral.withValues(alpha: 0.88));
    canvas.drawPath(
      line,
      Paint()
        ..color = BitePilotColors.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    for (int i = 0; i < coords.length; i++) {
      final isActive = i == activeIndex;
      canvas.drawCircle(
        coords[i],
        isActive ? 5.5 : 3.5,
        Paint()..color = isActive ? BitePilotColors.ink : BitePilotColors.butter,
      );
      canvas.drawCircle(
        coords[i],
        isActive ? 5.5 : 3.5,
        Paint()
          ..color = BitePilotColors.alabaster
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WavyAreaPainter oldDelegate) =>
      oldDelegate.activeIndex != activeIndex || oldDelegate.points != points;
}

/// Precision 12-hour Operational Timing dial matching the reference screenshot.
class RadialShiftClockDial extends StatefulWidget {
  const RadialShiftClockDial({
    super.key,
    this.activeHours = const [8, 9, 10, 11, 12, 1, 2, 3],
    this.size = 180,
  });

  final List<int> activeHours;
  final double size;

  @override
  State<RadialShiftClockDial> createState() => _RadialShiftClockDialState();
}

class _RadialShiftClockDialState extends State<RadialShiftClockDial> {
  int _selectedHour = 12;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _selectedHour = (_selectedHour % 12) + 1),
      child: Column(
        children: [
          SizedBox(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: _RadialDialPainter(
                activeHours: widget.activeHours,
                selectedHour: _selectedHour,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('UTC-5', style: BitePilotTypography.mono(context, size: 11)),
              Text(
                '${_selectedHour.toString().padLeft(2, '0')}:47:33',
                style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.coral),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RadialDialPainter extends CustomPainter {
  _RadialDialPainter({
    required this.activeHours,
    required this.selectedHour,
  });

  final List<int> activeHours;
  final int selectedHour;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) / 2) - 8;

    // White dial face
    canvas.drawCircle(center, radius, Paint()..color = BitePilotColors.alabaster);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = BitePilotColors.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // 60 precision tick marks
    for (int i = 0; i < 60; i++) {
      final a = (i / 60.0) * 2 * math.pi - math.pi / 2;
      final isMajor = i % 5 == 0;
      final inner = radius - (isMajor ? 10 : 6);
      canvas.drawLine(
        Offset(center.dx + math.cos(a) * inner, center.dy + math.sin(a) * inner),
        Offset(center.dx + math.cos(a) * (radius - 2), center.dy + math.sin(a) * (radius - 2)),
        Paint()
          ..color = BitePilotColors.ink.withValues(alpha: isMajor ? 0.85 : 0.35)
          ..strokeWidth = isMajor ? 1.6 : 1.0,
      );
    }

    // Concentric coral C-arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.45),
      0.8,
      math.pi * 1.45,
      false,
      Paint()
        ..color = BitePilotColors.coral
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.butt,
    );

    // Clock hands
    final handAngle = ((selectedHour / 12.0) * 2 * math.pi) - (math.pi / 2);
    canvas.drawLine(
      center,
      Offset(
        center.dx + math.cos(handAngle) * (radius * 0.62),
        center.dy + math.sin(handAngle) * (radius * 0.62),
      ),
      Paint()
        ..color = BitePilotColors.ink
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      center,
      Offset(center.dx - radius * 0.52, center.dy - radius * 0.14),
      Paint()
        ..color = BitePilotColors.ink
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(center, 4, Paint()..color = BitePilotColors.ink);
  }

  @override
  bool shouldRepaint(covariant _RadialDialPainter oldDelegate) =>
      oldDelegate.selectedHour != selectedHour;
}
