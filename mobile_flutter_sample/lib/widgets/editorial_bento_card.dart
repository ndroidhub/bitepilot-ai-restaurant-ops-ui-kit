import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/bitepilot_theme.dart';

class EditorialBentoCard extends StatelessWidget {
  const EditorialBentoCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.showArrow = false,
    this.arrowColor,
    this.radius = 24,
    this.borderColor,
  });

  final Widget child;
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool showArrow;
  final Color? arrowColor;
  final double radius;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = backgroundColor ??
        (isDark ? BitePilotColors.cardCarbon : BitePilotColors.cardLight);
    final stroke = borderColor ??
        (isDark ? BitePilotColors.darkBorder : BitePilotColors.ink);

    final content = Stack(
      children: [
        Padding(padding: padding, child: child),
        if (showArrow)
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: arrowColor ??
                    (bg == BitePilotColors.ink
                        ? BitePilotColors.alabaster
                        : BitePilotColors.ink),
                shape: BoxShape.circle,
                border: Border.all(color: stroke, width: 1.5),
              ),
              child: Icon(
                Icons.north_east_rounded,
                size: 16,
                color: (arrowColor ?? bg) == BitePilotColors.ink
                    ? BitePilotColors.alabaster
                    : BitePilotColors.ink,
              ),
            ),
          ),
      ],
    );

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(color: stroke, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap != null
          ? InkWell(onTap: onTap, child: content)
          : content,
    );
  }
}

class EditorialPillTag extends StatelessWidget {
  const EditorialPillTag({
    super.key,
    required this.label,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.onTap,
  });

  final String label;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = backgroundColor ??
        (isDark ? BitePilotColors.elevatedPill : BitePilotColors.alabaster);
    final fg = textColor ??
        (isDark ? BitePilotColors.alabaster : BitePilotColors.ink);
    final border = isDark ? BitePilotColors.darkBorder : BitePilotColors.ink;

    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: BitePilotTypography.body(
                context,
                size: 11.5,
                weight: FontWeight.w700,
                color: fg,
              ),
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: pill);
    }
    return pill;
  }
}

class LiveStatusBadge extends StatelessWidget {
  const LiveStatusBadge({
    super.key,
    this.label = 'LIVE',
    this.color = BitePilotColors.mint,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: BitePilotColors.ink, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: BitePilotColors.ink,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: BitePilotTypography.mono(
              context,
              size: 10,
              weight: FontWeight.w700,
              color: BitePilotColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}

/// Editorial top header matching "← REPORTS [all v]" / "← REVENUE" reference style.
class EditorialHeaderBar extends StatelessWidget {
  const EditorialHeaderBar({
    super.key,
    required this.title,
    this.trailingLabel,
    this.darkText = true,
    this.onTrailingTap,
  });

  final String title;
  final String? trailingLabel;
  final bool darkText;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    final fg = darkText ? BitePilotColors.ink : BitePilotColors.alabaster;
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: darkText ? BitePilotColors.alabaster : BitePilotColors.cardCarbon,
            shape: BoxShape.circle,
            border: Border.all(
              color: darkText ? BitePilotColors.ink : BitePilotColors.darkBorder,
              width: 1.3,
            ),
          ),
          child: Icon(Icons.arrow_back_rounded, size: 18, color: fg),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: BitePilotTypography.syne(context, size: 22, color: fg),
          ),
        ),
        if (trailingLabel != null)
          EditorialPillTag(
            label: trailingLabel!,
            backgroundColor: darkText ? BitePilotColors.alabaster : BitePilotColors.elevatedPill,
            textColor: fg,
            onTap: onTrailingTap,
          ),
      ],
    );
  }
}

/// Floating bottom navigation dock matching the reference screenshots.
class EditorialBottomDock extends StatefulWidget {
  const EditorialBottomDock({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<EditorialBottomDock> createState() => _EditorialBottomDockState();
}

class _EditorialBottomDockState extends State<EditorialBottomDock> {
  late int _idx = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.home_rounded,
      Icons.show_chart_rounded,
      Icons.shopping_bag_outlined,
      Icons.settings_outlined,
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: BitePilotColors.ink,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: BitePilotColors.darkBorder, width: 1.2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (i) {
          final active = i == _idx;
          return GestureDetector(
            onTap: () => setState(() => _idx = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: active ? BitePilotColors.alabaster : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icons[i],
                size: 20,
                color: active ? BitePilotColors.ink : BitePilotColors.mutedDark,
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Animated typewriter text effect for AI Co-Pilot & conversational insights.
class TypewriterAnimatedText extends StatefulWidget {
  const TypewriterAnimatedText({
    super.key,
    required this.text,
    this.style,
    this.speed = const Duration(milliseconds: 16),
  });

  final String text;
  final TextStyle? style;
  final Duration speed;

  @override
  State<TypewriterAnimatedText> createState() => _TypewriterAnimatedTextState();
}

class _TypewriterAnimatedTextState extends State<TypewriterAnimatedText> {
  int _charCount = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  @override
  void didUpdateWidget(covariant TypewriterAnimatedText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _startTyping();
    }
  }

  void _startTyping() {
    _timer?.cancel();
    _charCount = widget.text.length < 18 ? widget.text.length : 18;
    _timer = Timer.periodic(widget.speed, (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_charCount >= widget.text.length) {
        t.cancel();
      } else {
        setState(() => _charCount++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visible = widget.text.substring(0, _charCount.clamp(0, widget.text.length));
    return Text(visible, style: widget.style);
  }
}
