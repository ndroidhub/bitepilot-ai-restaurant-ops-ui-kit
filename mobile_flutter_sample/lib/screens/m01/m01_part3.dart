import 'package:flutter/material.dart';
import '../../models/screen_spec.dart';
import '../../theme/bitepilot_theme.dart';
import '../../widgets/editorial_bento_card.dart';
import '../../widgets/editorial_mascot_painter.dart';
import '../../widgets/interactive_chart_widgets.dart';

/// M01_19 - M01_22: Multi-Location Switcher
class M01LocationSwitcherScreen extends StatefulWidget {
  const M01LocationSwitcherScreen({
    super.key,
    required this.title,
    required this.accent,
    required this.initialIndex,
  });

  final String title;
  final Color accent;
  final int initialIndex;

  @override
  State<M01LocationSwitcherScreen> createState() => _M01LocationSwitcherScreenState();
}

class _M01LocationSwitcherScreenState extends State<M01LocationSwitcherScreen> {
  late int _activeStore = widget.initialIndex;

  final _stores = const [
    {'name': 'The Daily Grind, NY', 'rev': '\$8,420', 'labor': '26.4%', 'status': 'PEAK'},
    {'name': 'Astoria Kitchen', 'rev': '\$6,190', 'labor': '28.1%', 'status': 'LIVE'},
    {'name': 'Long Island City', 'rev': '\$5,840', 'labor': '24.9%', 'status': 'LIVE'},
    {'name': 'Brooklyn Bistro', 'rev': '\$9,110', 'labor': '27.2%', 'status': 'RUSH'},
    {'name': 'Rego Park Roastery', 'rev': '\$3,950', 'labor': '22.8%', 'status': 'CALM'},
  ];

  @override
  Widget build(BuildContext context) {
    final current = _stores[_activeStore];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: '5 NY LOCATIONS', backgroundColor: widget.accent, textColor: BitePilotColors.ink),
            LiveStatusBadge(label: current['status']!, color: BitePilotColors.mint),
          ],
        ),
        const SizedBox(height: 12),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 14),
        EditorialBentoCard(
          backgroundColor: BitePilotColors.ink,
          child: Row(
            children: [
              const EditorialMascot(kind: MascotKind.foodTruckVan, size: 70),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(current['name']!, style: BitePilotTypography.display(context, size: 17, color: BitePilotColors.alabaster)),
                    const SizedBox(height: 4),
                    Text('Today: ${current['rev']}  •  Labor: ${current['labor']}',
                        style: BitePilotTypography.mono(context, size: 12, color: BitePilotColors.mint)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(_stores.length, (i) {
          final s = _stores[i];
          final selected = i == _activeStore;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: EditorialBentoCard(
              backgroundColor: selected ? widget.accent : null,
              showArrow: selected,
              onTap: () => setState(() => _activeStore = i),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s['name']!, style: BitePilotTypography.display(context, size: 15, color: selected ? BitePilotColors.ink : null)),
                      Text('Labor ${s['labor']}', style: BitePilotTypography.mono(context, size: 11, color: selected ? BitePilotColors.ink : BitePilotColors.mutedLight)),
                    ],
                  ),
                  Text(s['rev']!, style: BitePilotTypography.mono(context, size: 15, color: selected ? BitePilotColors.ink : BitePilotColors.coral)),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

/// M01_23 - M01_26: Seating Capacity, Table Zone Wizard & Radial Hours
class M01ZoneWizardScreen extends StatefulWidget {
  const M01ZoneWizardScreen({
    super.key,
    required this.title,
    required this.showClock,
    required this.accent,
  });

  final String title;
  final bool showClock;
  final Color accent;

  @override
  State<M01ZoneWizardScreen> createState() => _M01ZoneWizardScreenState();
}

class _M01ZoneWizardScreenState extends State<M01ZoneWizardScreen> {
  final Map<String, int> _zones = {
    'Main Dining': 42,
    'Bar Counter': 14,
    'Patio / Sidewalk': 18,
    'Private Booths': 12,
  };

  @override
  Widget build(BuildContext context) {
    final total = _zones.values.reduce((a, b) => a + b);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: 'FLOOR & HOURS', backgroundColor: widget.accent, textColor: BitePilotColors.ink),
            LiveStatusBadge(label: '$total SEATS', color: BitePilotColors.butter),
          ],
        ),
        const SizedBox(height: 12),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 14),
        if (widget.showClock)
          EditorialBentoCard(
            child: Column(
              children: [
                Text('Operating Hours Dial (Tap to Cycle)',
                    style: BitePilotTypography.body(context, size: 13, weight: FontWeight.w700)),
                const SizedBox(height: 8),
                const RadialShiftClockDial(),
              ],
            ),
          )
        else
          EditorialBentoCard(
            backgroundColor: BitePilotColors.ink,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TOTAL CAPACITY', style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.mint)),
                    Text('$total Seats', style: BitePilotTypography.syne(context, size: 28, color: BitePilotColors.alabaster)),
                  ],
                ),
                const EditorialMascot(kind: MascotKind.inventoryOwl, size: 66),
              ],
            ),
          ),
        const SizedBox(height: 12),
        ..._zones.entries.map((entry) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: EditorialBentoCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(entry.key, style: BitePilotTypography.display(context, size: 15)),
                        Text('${entry.value} seats active', style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.mutedLight)),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => setState(() => _zones[entry.key] = (entry.value - 2).clamp(0, 120)),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('${entry.value}', style: BitePilotTypography.mono(context, size: 16)),
                        IconButton(
                          onPressed: () => setState(() => _zones[entry.key] = (entry.value + 2).clamp(0, 120)),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

/// M01_27 - M01_30: US Tax & Tip Pool Rule Configurator
class M01TaxTipRuleScreen extends StatefulWidget {
  const M01TaxTipRuleScreen({
    super.key,
    required this.title,
    required this.accent,
  });

  final String title;
  final Color accent;

  @override
  State<M01TaxTipRuleScreen> createState() => _M01TaxTipRuleScreenState();
}

class _M01TaxTipRuleScreenState extends State<M01TaxTipRuleScreen> {
  double _nyTaxRate = 8.875;
  double _fohShare = 72;
  bool _autoGrat18 = true;

  @override
  Widget build(BuildContext context) {
    final bohShare = 100 - _fohShare;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: 'US COMPLIANCE', backgroundColor: widget.accent, textColor: BitePilotColors.ink),
            const LiveStatusBadge(label: 'NYC 8.875%', color: BitePilotColors.mint),
          ],
        ),
        const SizedBox(height: 12),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 14),
        EditorialBentoCard(
          backgroundColor: BitePilotColors.ink,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TIP POOL SPLIT (FOH / BOH)', style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.mint)),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('FOH ${_fohShare.round()}%', style: BitePilotTypography.syne(context, size: 22, color: BitePilotColors.butter)),
                  Text('BOH ${bohShare.round()}%', style: BitePilotTypography.syne(context, size: 22, color: BitePilotColors.coral)),
                ],
              ),
              Slider(
                value: _fohShare,
                min: 50,
                max: 90,
                divisions: 8,
                activeColor: BitePilotColors.butter,
                onChanged: (v) => setState(() => _fohShare = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        EditorialBentoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('State + City Sales Tax', style: BitePilotTypography.display(context, size: 15)),
                  Text('${_nyTaxRate.toStringAsFixed(3)}%', style: BitePilotTypography.mono(context, size: 15, color: BitePilotColors.coral)),
                ],
              ),
              Slider(
                value: _nyTaxRate,
                min: 4.0,
                max: 10.5,
                divisions: 26,
                activeColor: BitePilotColors.ink,
                onChanged: (v) => setState(() => _nyTaxRate = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        EditorialBentoCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Auto-Gratuity 18% (6+ Guests)', style: BitePilotTypography.body(context, size: 13, weight: FontWeight.w700)),
                    Text('Applies to dine-in & private patio tabs', style: BitePilotTypography.body(context, size: 11, color: BitePilotColors.mutedLight)),
                  ],
                ),
              ),
              Switch(
                value: _autoGrat18,
                activeTrackColor: BitePilotColors.mint,
                activeThumbColor: BitePilotColors.ink,
                onChanged: (v) => setState(() => _autoGrat18 = v),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

List<ScreenSpec> buildM01Part3Screens() => [
      ScreenSpec(
        id: 'm01_19',
        moduleId: 'M01',
        index: 19,
        title: 'Multi-Location Switcher',
        subtitle: 'Live NYC & Queens store performance switcher',
        category: 'Location & Rules',
        builder: (_) => const M01LocationSwitcherScreen(title: 'SWITCH ACTIVE\nSTOREFRONT', accent: BitePilotColors.butter, initialIndex: 0),
      ),
      ScreenSpec(
        id: 'm01_20',
        moduleId: 'M01',
        index: 20,
        title: 'Astoria Kitchen Hub',
        subtitle: 'Astoria unit revenue & labor benchmark',
        category: 'Location & Rules',
        builder: (_) => const M01LocationSwitcherScreen(title: 'ASTORIA KITCHEN\nCOMMAND HUB', accent: BitePilotColors.mint, initialIndex: 1),
      ),
      ScreenSpec(
        id: 'm01_21',
        moduleId: 'M01',
        index: 21,
        title: 'Long Island City Node',
        subtitle: 'LIC commissary & lunch rush switcher',
        category: 'Location & Rules',
        builder: (_) => const M01LocationSwitcherScreen(title: 'LONG ISLAND CITY\nOPERATIONS', accent: BitePilotColors.periwinkle, initialIndex: 2),
      ),
      ScreenSpec(
        id: 'm01_22',
        moduleId: 'M01',
        index: 22,
        title: 'Brooklyn Bistro Switcher',
        subtitle: 'High-volume dinner & patio unit selector',
        category: 'Location & Rules',
        builder: (_) => const M01LocationSwitcherScreen(title: 'BROOKLYN BISTRO\nPORTFOLIO', accent: BitePilotColors.coral, initialIndex: 3),
      ),
      ScreenSpec(
        id: 'm01_23',
        moduleId: 'M01',
        index: 23,
        title: 'Seating Capacity Wizard',
        subtitle: 'Interactive dining, bar & patio seat counter',
        category: 'Location & Rules',
        builder: (_) => const M01ZoneWizardScreen(title: 'SEATING CAPACITY\n& TABLE ZONES', showClock: false, accent: BitePilotColors.butter),
      ),
      ScreenSpec(
        id: 'm01_24',
        moduleId: 'M01',
        index: 24,
        title: 'Patio & Sidewalk Zones',
        subtitle: 'Seasonal NYC outdoor dining seat allocation',
        category: 'Location & Rules',
        builder: (_) => const M01ZoneWizardScreen(title: 'PATIO & SIDEWALK\nCAPACITY', showClock: false, accent: BitePilotColors.mint),
      ),
      ScreenSpec(
        id: 'm01_25',
        moduleId: 'M01',
        index: 25,
        title: 'Operating Hours Radial Dial',
        subtitle: '12-hour interactive shift & service clock',
        category: 'Location & Rules',
        builder: (_) => const M01ZoneWizardScreen(title: 'SERVICE HOURS\nRADIAL DIAL', showClock: true, accent: BitePilotColors.coral),
      ),
      ScreenSpec(
        id: 'm01_26',
        moduleId: 'M01',
        index: 26,
        title: 'Brunch & Late-Night Windows',
        subtitle: 'Daypart cutover & kitchen last-call dial',
        category: 'Location & Rules',
        builder: (_) => const M01ZoneWizardScreen(title: 'DAYPART & LAST\nCALL WINDOWS', showClock: true, accent: BitePilotColors.periwinkle),
      ),
      ScreenSpec(
        id: 'm01_27',
        moduleId: 'M01',
        index: 27,
        title: 'US Sales Tax & Tip Pool',
        subtitle: 'NYC 8.875% tax & FOH/BOH tip split slider',
        category: 'Location & Rules',
        builder: (_) => const M01TaxTipRuleScreen(title: 'TAX & TIP POOL\nCONFIGURATOR', accent: BitePilotColors.mint),
      ),
      ScreenSpec(
        id: 'm01_28',
        moduleId: 'M01',
        index: 28,
        title: 'QuickBooks Tax Mapping',
        subtitle: 'Beverage vs prepared food GL tax buckets',
        category: 'Location & Rules',
        builder: (_) => const M01TaxTipRuleScreen(title: 'QUICKBOOKS TAX\nGL MAPPING', accent: BitePilotColors.butter),
      ),
      ScreenSpec(
        id: 'm01_29',
        moduleId: 'M01',
        index: 29,
        title: 'Credit Card Surcharge Rules',
        subtitle: 'US dual-pricing & cash discount compliance',
        category: 'Location & Rules',
        builder: (_) => const M01TaxTipRuleScreen(title: 'DUAL PRICING &\nTIP RULES', accent: BitePilotColors.coral),
      ),
      ScreenSpec(
        id: 'm01_30',
        moduleId: 'M01',
        index: 30,
        title: 'Overtime & Break Compliance',
        subtitle: 'NY State spread-of-hours & meal break rules',
        category: 'Location & Rules',
        builder: (_) => const M01TaxTipRuleScreen(title: 'NY LABOR & TIP\nCOMPLIANCE', accent: BitePilotColors.periwinkle),
      ),
    ];
