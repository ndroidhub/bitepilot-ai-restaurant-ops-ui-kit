import 'package:flutter/material.dart';
import '../../models/screen_spec.dart';
import '../../theme/bitepilot_theme.dart';
import '../../widgets/editorial_bento_card.dart';
import '../../widgets/editorial_mascot_painter.dart';

/// M01_01: Atmospheric Editorial Splash
class M0101SplashScreen extends StatefulWidget {
  const M0101SplashScreen({super.key});
  @override
  State<M0101SplashScreen> createState() => _M0101SplashScreenState();
}

class _M0101SplashScreenState extends State<M0101SplashScreen> {
  String _selectedMode = 'Single Store';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: BitePilotColors.sageStudio,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              EditorialPillTag(
                label: 'BITEPILOT AI v4.2',
                backgroundColor: BitePilotColors.butter,
              ),
              LiveStatusBadge(label: 'US-EAST', color: BitePilotColors.mint),
            ],
          ),
          const Spacer(),
          Center(
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: BitePilotColors.alabaster,
                shape: BoxShape.circle,
                border: Border.all(color: BitePilotColors.ink, width: 2),
              ),
              child: const EditorialMascot(
                kind: MascotKind.chefCopilot,
                size: 120,
                accentColor: BitePilotColors.coral,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'RUN YOUR\nFLOOR LIKE\nCLOCKWORK.',
            style: BitePilotTypography.syne(
              context,
              size: 36,
              color: BitePilotColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Editorial POS, live prime-cost telemetry, and AI shift co-pilot built for US hospitality.',
            style: BitePilotTypography.body(
              context,
              size: 14,
              color: BitePilotColors.ink.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            children: ['Single Store', 'Multi-Unit', 'Cloud Kitchen'].map((m) {
              final active = m == _selectedMode;
              return EditorialPillTag(
                label: m,
                backgroundColor:
                    active ? BitePilotColors.ink : BitePilotColors.alabaster,
                textColor:
                    active ? BitePilotColors.alabaster : BitePilotColors.ink,
                onTap: () => setState(() => _selectedMode = m),
              );
            }).toList(),
          ),
          const Spacer(),
          EditorialBentoCard(
            backgroundColor: BitePilotColors.ink,
            showArrow: true,
            arrowColor: BitePilotColors.butter,
            onTap: () => setState(() {}),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Launch $_selectedMode',
                        overflow: TextOverflow.ellipsis,
                        style: BitePilotTypography.display(
                          context,
                          size: 18,
                          color: BitePilotColors.alabaster,
                        ),
                      ),
                      Text(
                        'The Daily Grind, NY • Ready',
                        overflow: TextOverflow.ellipsis,
                        style: BitePilotTypography.mono(
                          context,
                          size: 11,
                          color: BitePilotColors.mint,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// M01_02 to M01_07: Concept Selectors with distinct layouts
class M01ConceptScreen extends StatefulWidget {
  const M01ConceptScreen({
    super.key,
    required this.screenNumber,
    required this.headline,
    required this.mascot,
    required this.accent,
    required this.concepts,
    required this.defaultSelected,
    required this.metricLabel,
    required this.metricValue,
  });

  final int screenNumber;
  final String headline;
  final MascotKind mascot;
  final Color accent;
  final List<Map<String, String>> concepts;
  final int defaultSelected;
  final String metricLabel;
  final String metricValue;

  @override
  State<M01ConceptScreen> createState() => _M01ConceptScreenState();
}

class _M01ConceptScreenState extends State<M01ConceptScreen> {
  late int _selected = widget.defaultSelected;

  @override
  Widget build(BuildContext context) {
    final activeConcept = widget.concepts[_selected];

    return Container(
      color: BitePilotColors.periwinkle,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: Column(
        children: [
          const EditorialHeaderBar(
            title: 'CATEGORIES',
            darkText: false,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Tab 1: Coral peeking top folder
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => setState(() => _selected = 0),
                        child: Container(
                          height: 110,
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                          decoration: BoxDecoration(
                            color: BitePilotColors.coral,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(color: BitePilotColors.ink, width: 1.8),
                          ),
                          child: Text(
                            widget.concepts[0]['title']!.toUpperCase(),
                            style: BitePilotTypography.syne(context, size: 19, color: BitePilotColors.ink),
                          ),
                        ),
                      ),
                    ),
                    // Tab 2: Ink peeking middle folder
                    Positioned(
                      top: 52,
                      left: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => setState(() => _selected = 1),
                        child: Container(
                          height: 110,
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                          decoration: BoxDecoration(
                            color: BitePilotColors.ink,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(color: BitePilotColors.ink, width: 1.8),
                          ),
                          child: Text(
                            widget.concepts[1]['title']!.toUpperCase(),
                            style: BitePilotTypography.syne(context, size: 19, color: BitePilotColors.alabaster),
                          ),
                        ),
                      ),
                    ),
                    // Tab 3: Butter hero front folder card
                    Positioned(
                      top: 104,
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: BitePilotColors.butter,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: BitePilotColors.ink, width: 1.8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    activeConcept['title']!.toUpperCase().replaceFirst(' ', '\n'),
                                    style: BitePilotTypography.syne(context, size: 28, color: BitePilotColors.ink),
                                  ),
                                ),
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    color: BitePilotColors.ink,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.north_east_rounded, size: 18, color: BitePilotColors.alabaster),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                const EditorialPillTag(
                                  label: '● < 20 seats',
                                  backgroundColor: BitePilotColors.alabaster,
                                  textColor: BitePilotColors.ink,
                                ),
                                EditorialPillTag(
                                  label: '● ${widget.metricValue}',
                                  backgroundColor: BitePilotColors.alabaster,
                                  textColor: BitePilotColors.ink,
                                ),
                              ],
                            ),
                            const Spacer(),
                            Center(
                              child: EditorialMascot(
                                kind: widget.mascot,
                                size: 180,
                                accentColor: widget.accent,
                              ),
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// M01_08: Role-Based Welcome
class M0108RoleWelcomeScreen extends StatefulWidget {
  const M0108RoleWelcomeScreen({super.key});
  @override
  State<M0108RoleWelcomeScreen> createState() => _M0108RoleWelcomeScreenState();
}

class _M0108RoleWelcomeScreenState extends State<M0108RoleWelcomeScreen> {
  int _roleIdx = 0;
  final _roles = const [
    {'role': 'General Manager', 'name': 'Hanna Vance', 'store': 'The Daily Grind, NY', 'perm': 'Full P&L + Payroll'},
    {'role': 'Sous Chef', 'name': 'Marcus Cole', 'store': 'Astoria Kitchen', 'perm': 'KDS + Prep + Waste'},
    {'role': 'Lead Bartender', 'name': 'Elena Brooks', 'store': 'Brooklyn Bistro', 'perm': 'Bar POS + Tip Pool'},
    {'role': 'Expediter', 'name': 'Chloe Park', 'store': 'Long Island City', 'perm': 'Expo + Runner Sync'},
  ];

  @override
  Widget build(BuildContext context) {
    final active = _roles[_roleIdx];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: 'ROLE WELCOME', backgroundColor: BitePilotColors.periwinkle, textColor: Colors.white),
            LiveStatusBadge(label: '4 ROLES', color: BitePilotColors.mint),
          ],
        ),
        const SizedBox(height: 12),
        Text('WHO IS RUNNING\nTHIS SHIFT?', style: BitePilotTypography.syne(context, size: 26)),
        const SizedBox(height: 14),
        EditorialBentoCard(
          backgroundColor: BitePilotColors.butter,
          showArrow: true,
          child: Row(
            children: [
              const EditorialMascot(kind: MascotKind.cashRegisterBot, size: 78),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(active['name']!, style: BitePilotTypography.display(context, size: 19, color: BitePilotColors.ink)),
                    Text(active['role']!, style: BitePilotTypography.body(context, size: 13, weight: FontWeight.w700, color: BitePilotColors.ink)),
                    const SizedBox(height: 4),
                    Text('${active['store']} • ${active['perm']}',
                        style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.ink)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _roles.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.25,
          ),
          itemBuilder: (context, i) {
            final r = _roles[i];
            final selected = i == _roleIdx;
            return EditorialBentoCard(
              backgroundColor: selected ? BitePilotColors.ink : null,
              onTap: () => setState(() => _roleIdx = i),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  EditorialPillTag(
                    label: r['role']!,
                    backgroundColor: selected ? BitePilotColors.mint : BitePilotColors.alabaster,
                    textColor: BitePilotColors.ink,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r['name']!,
                        style: BitePilotTypography.display(
                          context,
                          size: 15,
                          color: selected ? BitePilotColors.alabaster : null,
                        ),
                      ),
                      Text(
                        r['store']!,
                        style: BitePilotTypography.body(
                          context,
                          size: 11,
                          color: selected ? BitePilotColors.mutedDark : BitePilotColors.mutedLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

List<ScreenSpec> buildM01Part1Screens() => [
      ScreenSpec(
        id: 'm01_01',
        moduleId: 'M01',
        index: 1,
        title: 'Editorial Splash & Entry',
        subtitle: 'Chef Bot mascot + store mode selector',
        category: 'Splash & Concept',
        builder: (_) => const M0101SplashScreen(),
      ),
      ScreenSpec(
        id: 'm01_02',
        moduleId: 'M01',
        index: 2,
        title: 'High-Volume Concept Setup',
        subtitle: 'Fast-casual & multi-station rush presets',
        category: 'Splash & Concept',
        builder: (_) => const M01ConceptScreen(
          screenNumber: 2,
          headline: 'SELECT STORE\nVOLUME TIER',
          mascot: MascotKind.cashRegisterBot,
          accent: BitePilotColors.coral,
          defaultSelected: 0,
          metricLabel: 'TARGET DAILY COVERS',
          metricValue: '650+ / DAY',
          concepts: [
            {'tag': 'HV', 'title': 'High-Volume Flagship', 'desc': '3+ POS lanes, KDS bump bar & auto-batching'},
            {'tag': 'LS', 'title': 'Local Neighborhood Spot', 'desc': '40–85 seats, balanced dine-in & DoorDash'},
            {'tag': 'SE', 'title': 'Small Eatery (<20 seats)', 'desc': 'Counter service + compact espresso bar'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_03',
        moduleId: 'M01',
        index: 3,
        title: 'Local Spot & Bistro Preset',
        subtitle: 'Neighborhood dining & patio floor routing',
        category: 'Splash & Concept',
        builder: (_) => const M01ConceptScreen(
          screenNumber: 3,
          headline: 'NEIGHBORHOOD\nBISTRO PROFILE',
          mascot: MascotKind.chefCopilot,
          accent: BitePilotColors.butter,
          defaultSelected: 1,
          metricLabel: 'AVG TABLE TURN',
          metricValue: '48 MIN',
          concepts: [
            {'tag': 'BR', 'title': 'Brooklyn Bistro', 'desc': 'Full bar + patio + brunch waitlist'},
            {'tag': 'AS', 'title': 'Astoria Kitchen', 'desc': 'Open kitchen + 18 two-tops + UberEats'},
            {'tag': 'DG', 'title': 'The Daily Grind, NY', 'desc': 'All-day cafe + pastry prep + Square sync'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_04',
        moduleId: 'M01',
        index: 4,
        title: 'Small Eatery (<20 Seats)',
        subtitle: 'Compact counter POS & quick ticket flow',
        category: 'Splash & Concept',
        builder: (_) => const M01ConceptScreen(
          screenNumber: 4,
          headline: 'COMPACT COUNTER\n<20 SEATS',
          mascot: MascotKind.inventoryOwl,
          accent: BitePilotColors.mint,
          defaultSelected: 0,
          metricLabel: 'COUNTER SPEED TARGET',
          metricValue: '42 SEC / ORDER',
          concepts: [
            {'tag': 'CS', 'title': 'Counter + Grab-n-Go', 'desc': 'Single iPad POS + thermal receipt printer'},
            {'tag': 'PK', 'title': 'Pickup Window Only', 'desc': 'QR order-ahead + SMS ready ping'},
            {'tag': 'HY', 'title': 'Hybrid Counter + 14 Seats', 'desc': 'Table tent numbers + runner alerts'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_05',
        moduleId: 'M01',
        index: 5,
        title: 'Cloud Kitchen & Virtual Brands',
        subtitle: 'Multi-brand DoorDash & UberEats consolidation',
        category: 'Splash & Concept',
        builder: (_) => const M01ConceptScreen(
          screenNumber: 5,
          headline: 'CLOUD KITCHEN\nBRAND ROUTER',
          mascot: MascotKind.deliveryRocket,
          accent: BitePilotColors.periwinkle,
          defaultSelected: 0,
          metricLabel: 'DELIVERY DISPATCH SLA',
          metricValue: '11.4 MIN',
          concepts: [
            {'tag': '3B', 'title': '3 Virtual Brands / 1 Line', 'desc': 'Unified KDS with brand-colored tickets'},
            {'tag': 'DD', 'title': 'DoorDash + UberEats Direct', 'desc': 'Zero-tablet auto-accept & 86 sync'},
            {'tag': 'CM', 'title': 'Commissary Hub', 'desc': 'Bulk prep batches for 4 satellite kitchens'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_06',
        moduleId: 'M01',
        index: 6,
        title: 'Coffee Roastery & Bakery',
        subtitle: 'Batch roast tracking & morning rush queue',
        category: 'Splash & Concept',
        builder: (_) => const M01ConceptScreen(
          screenNumber: 6,
          headline: 'COFFEE ROASTERY\n& BAKERY FLOW',
          mascot: MascotKind.radialShiftClock,
          accent: BitePilotColors.butter,
          defaultSelected: 0,
          metricLabel: 'PEAK 8AM THROUGHPUT',
          metricValue: '94 DRINKS / HR',
          concepts: [
            {'tag': 'ES', 'title': 'Dual Espresso Bar', 'desc': 'Separate milk-alt & cold-brew labelers'},
            {'tag': 'BK', 'title': 'In-House Pastry Bake', 'desc': '5:00 AM oven batch & sell-through alerts'},
            {'tag': 'WS', 'title': 'Wholesale Bean Accounts', 'desc': 'QuickBooks B2B invoicing + par levels'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_07',
        moduleId: 'M01',
        index: 7,
        title: 'Food Truck Fleet & Franchise HQ',
        subtitle: 'GPS commissary sync & multi-unit rollout',
        category: 'Splash & Concept',
        builder: (_) => const M01ConceptScreen(
          screenNumber: 7,
          headline: 'FOOD TRUCK &\nFRANCHISE HQ',
          mascot: MascotKind.foodTruckVan,
          accent: BitePilotColors.coral,
          defaultSelected: 0,
          metricLabel: 'FLEET CONNECTIVITY',
          metricValue: '5G + OFFLINE EDGE',
          concepts: [
            {'tag': 'FT', 'title': 'Mobile Food Truck Fleet', 'desc': 'Offline-first POS + generator fuel logs'},
            {'tag': 'FD', 'title': 'Fine Dining Tasting Room', 'desc': 'Course pacing + sommelier cellar sync'},
            {'tag': 'HQ', 'title': 'Regional Franchise HQ', 'desc': 'Royalty ledger + cross-store benchmarks'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_08',
        moduleId: 'M01',
        index: 8,
        title: 'Role-Based Welcome',
        subtitle: 'GM, Sous Chef, Bartender & Expediter entry',
        category: 'Splash & Concept',
        builder: (_) => const M0108RoleWelcomeScreen(),
      ),
    ];
