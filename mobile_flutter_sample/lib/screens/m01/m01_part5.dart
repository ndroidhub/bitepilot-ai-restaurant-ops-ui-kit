import 'package:flutter/material.dart';
import '../../models/screen_spec.dart';
import '../../theme/bitepilot_theme.dart';
import '../../widgets/editorial_bento_card.dart';
import '../../widgets/editorial_mascot_painter.dart';

/// M01_43 - M01_50: Readiness Checklist, Health Score 98/100, Shift Briefing & Quick-Tour
class M01ReadinessScreen extends StatefulWidget {
  const M01ReadinessScreen({
    super.key,
    required this.badge,
    required this.title,
    required this.score,
    required this.accent,
    required this.mascot,
    required this.tasks,
  });

  final String badge;
  final String title;
  final int score;
  final Color accent;
  final MascotKind mascot;
  final List<String> tasks;

  @override
  State<M01ReadinessScreen> createState() => _M01ReadinessScreenState();
}

class _M01ReadinessScreenState extends State<M01ReadinessScreen> {
  late final List<bool> _done = List.generate(widget.tasks.length, (i) => i < widget.tasks.length - 1);

  @override
  Widget build(BuildContext context) {
    final completedCount = _done.where((e) => e).length;
    final liveScore = ((completedCount / _done.length) * widget.score).round();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: widget.badge, backgroundColor: widget.accent, textColor: BitePilotColors.ink),
            LiveStatusBadge(label: '$liveScore/100', color: BitePilotColors.mint),
          ],
        ),
        const SizedBox(height: 12),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 14),
        EditorialBentoCard(
          backgroundColor: BitePilotColors.ink,
          child: Row(
            children: [
              EditorialMascot(kind: widget.mascot, size: 74, accentColor: widget.accent),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('READINESS SCORE', style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.mint)),
                    Text('$liveScore / 100', style: BitePilotTypography.syne(context, size: 30, color: BitePilotColors.alabaster)),
                    Text('$completedCount of ${_done.length} checks verified',
                        style: BitePilotTypography.body(context, size: 12, color: BitePilotColors.mutedDark)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(widget.tasks.length, (i) {
          final checked = _done[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: EditorialBentoCard(
              backgroundColor: checked ? BitePilotColors.mint.withValues(alpha: 0.25) : null,
              onTap: () => setState(() => _done[i] = !_done[i]),
              child: Row(
                children: [
                  Icon(
                    checked ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                    color: checked ? BitePilotColors.ink : BitePilotColors.mutedLight,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.tasks[i],
                      style: BitePilotTypography.body(context, size: 13, weight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

List<ScreenSpec> buildM01Part5Screens() => [
      ScreenSpec(
        id: 'm01_43',
        moduleId: 'M01',
        index: 43,
        title: 'Onboarding Readiness List',
        subtitle: 'Interactive pre-launch checklist for The Daily Grind',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'CHECKLIST',
          title: 'GO-LIVE READINESS\nCHECKLIST',
          score: 98,
          accent: BitePilotColors.mint,
          mascot: MascotKind.chefCopilot,
          tasks: [
            'Connect Toast / Square Menu & Modifiers',
            'Verify NYC 8.875% Sales Tax & Tip Pool',
            'Pair Hot Line & Espresso Printers',
            'Invite Hanna, Marcus & Elena via Homebase',
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_44',
        moduleId: 'M01',
        index: 44,
        title: 'Live Health Check Score',
        subtitle: '98/100 system telemetry & latency audit',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'HEALTH 98',
          title: 'LIVE SYSTEM\nHEALTH SCORE',
          score: 98,
          accent: BitePilotColors.butter,
          mascot: MascotKind.cashRegisterBot,
          tasks: [
            'POS LAN Latency: 4ms (Target <15ms)',
            'QuickBooks OAuth Token: Valid 89d',
            'DoorDash 86-Sync Webhook: 200 OK',
            'Offline SQLite Edge Vault: Armed',
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_45',
        moduleId: 'M01',
        index: 45,
        title: 'First-Day Shift Briefing',
        subtitle: 'AM huddle targets, 86s & VIP reservations',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'AM HUDDLE',
          title: 'FIRST-DAY SHIFT\nBRIEFING CARD',
          score: 100,
          accent: BitePilotColors.coral,
          mascot: MascotKind.radialShiftClock,
          tasks: [
            'Target Lunch AOV: \$28.50 (+6% vs last Fri)',
            'Labor Budget Cap: 27.5% (\$1,840)',
            'Prep Alert: 24x Brioche Buns Low',
            'VIP 4-Top at 12:30 PM (Patio #04)',
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_46',
        moduleId: 'M01',
        index: 46,
        title: 'Quick-Tour Interactive Overlay',
        subtitle: 'Guided 4-step floor & AI co-pilot tour',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'QUICK TOUR',
          title: 'INTERACTIVE\nPRODUCT TOUR',
          score: 100,
          accent: BitePilotColors.periwinkle,
          mascot: MascotKind.deliveryRocket,
          tasks: [
            'Step 1: Tap any Bento Card for Deep Dive',
            'Step 2: Use Voice Co-Pilot for Labor Cuts',
            'Step 3: Long-Press KDS Tickets to Bump',
            'Step 4: Switch NY Locations in Top Bar',
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_47',
        moduleId: 'M01',
        index: 47,
        title: 'Astoria Opening Audit',
        subtitle: 'Opening manager line-check & temp log',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'ASTORIA AM',
          title: 'ASTORIA OPENING\nLINE AUDIT',
          score: 96,
          accent: BitePilotColors.mint,
          mascot: MascotKind.inventoryOwl,
          tasks: [
            'Walk-in Cooler Temp: 36°F Verified',
            'Espresso Grinder Dialed (18.5g / 29s)',
            'Opening Cash Drawer: \$450.00',
            'Grill Hood & Ansul System Clear',
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_48',
        moduleId: 'M01',
        index: 48,
        title: 'Brooklyn Bistro Launch Gate',
        subtitle: 'Dinner service readiness & bar par check',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'BROOKLYN PM',
          title: 'BROOKLYN BISTRO\nLAUNCH GATE',
          score: 99,
          accent: BitePilotColors.butter,
          mascot: MascotKind.chefCopilot,
          tasks: [
            'Bar Garnish & Batch Cocktails Prepped',
            'Patio Heaters & Lighting Armed',
            'Resy / Google Reserve Waitlist Synced',
            '6PM Rush Staffing: 7 Active Staff',
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_49',
        moduleId: 'M01',
        index: 49,
        title: 'Data Migration Verification',
        subtitle: 'Historical 90-day Toast & Xero import check',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'DATA IMPORT',
          title: '90-DAY MIGRATION\nVERIFICATION',
          score: 97,
          accent: BitePilotColors.periwinkle,
          mascot: MascotKind.cashRegisterBot,
          tasks: [
            'Imported 14,820 Historical Checks',
            'Mapped 142 Menu Items & Modifiers',
            'Reconciled Xero Chart of Accounts',
            'Trained AI Forecast Model on NY Weather',
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_50',
        moduleId: 'M01',
        index: 50,
        title: 'M01 Complete — Go Live',
        subtitle: 'All 50 Onboarding & Auth checks passed',
        category: 'Go-Live',
        builder: (_) => const M01ReadinessScreen(
          badge: 'M01 COMPLETE',
          title: 'READY FOR LIVE\nSERVICE!',
          score: 100,
          accent: BitePilotColors.coral,
          mascot: MascotKind.deliveryRocket,
          tasks: [
            'The Daily Grind, NY — Online',
            'Astoria Kitchen & LIC — Online',
            'BitePilot AI Co-Pilot — Armed',
            'Tap Proceed to Enter AI Ops Command',
          ],
        ),
      ),
    ];
