import 'package:flutter/material.dart';
import '../../models/screen_spec.dart';
import '../../theme/bitepilot_theme.dart';
import '../../widgets/editorial_bento_card.dart';
import '../../widgets/editorial_mascot_painter.dart';

/// M01_09 - M01_12: Manager SSO / Passkey & Auth Variants
class M01AuthPasskeyScreen extends StatefulWidget {
  const M01AuthPasskeyScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.primaryMethod,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final String badge;
  final String primaryMethod;
  final Color accent;

  @override
  State<M01AuthPasskeyScreen> createState() => _M01AuthPasskeyScreenState();
}

class _M01AuthPasskeyScreenState extends State<M01AuthPasskeyScreen> {
  String _provider = 'Google Workspace';
  bool _rememberDevice = true;
  bool _signedIn = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: widget.badge, backgroundColor: widget.accent, textColor: BitePilotColors.ink),
            LiveStatusBadge(
              label: _signedIn ? 'VERIFIED' : 'SSO READY',
              color: _signedIn ? BitePilotColors.mint : BitePilotColors.butter,
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 6),
        Text(widget.subtitle, style: BitePilotTypography.body(context, size: 13, color: BitePilotColors.mutedLight)),
        const SizedBox(height: 16),
        EditorialBentoCard(
          backgroundColor: BitePilotColors.ink,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const EditorialMascot(kind: MascotKind.chefCopilot, size: 54),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hanna Vance • GM',
                            style: BitePilotTypography.display(context, size: 16, color: BitePilotColors.alabaster)),
                        Text('hanna@dailygrindny.com',
                            style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.mint)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['Google Workspace', 'Apple Passkey', 'Okta SSO', 'Toast ID'].map((p) {
                  final active = p == _provider;
                  return EditorialPillTag(
                    label: p,
                    backgroundColor: active ? widget.accent : BitePilotColors.elevatedPill,
                    textColor: active ? BitePilotColors.ink : BitePilotColors.alabaster,
                    onTap: () => setState(() => _provider = p),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        EditorialBentoCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Trust iPad Terminal #04 (30 days)',
                  style: BitePilotTypography.body(context, size: 13, weight: FontWeight.w600)),
              Switch(
                value: _rememberDevice,
                activeTrackColor: BitePilotColors.mint,
                activeThumbColor: BitePilotColors.ink,
                onChanged: (v) => setState(() => _rememberDevice = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        EditorialBentoCard(
          backgroundColor: _signedIn ? BitePilotColors.mint : widget.accent,
          showArrow: true,
          onTap: () => setState(() => _signedIn = !_signedIn),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _signedIn ? 'Authenticated via $_provider' : '${widget.primaryMethod} with $_provider',
                style: BitePilotTypography.display(context, size: 17, color: BitePilotColors.ink),
              ),
              const SizedBox(height: 4),
              Text(
                _signedIn ? 'Tap to lock session' : 'Hardware-backed FIDO2 token check',
                style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.ink),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// M01_13 - M01_15: 6-Digit Kitchen PIN Pad with Tactile Feedback
class M01PinPadScreen extends StatefulWidget {
  const M01PinPadScreen({
    super.key,
    required this.stationTitle,
    required this.staffHint,
    required this.accent,
  });

  final String stationTitle;
  final String staffHint;
  final Color accent;

  @override
  State<M01PinPadScreen> createState() => _M01PinPadScreenState();
}

class _M01PinPadScreenState extends State<M01PinPadScreen> {
  String _pin = '482';

  void _press(String digit) {
    if (_pin.length < 6) {
      setState(() => _pin += digit);
    }
  }

  void _backspace() {
    if (_pin.isNotEmpty) {
      setState(() => _pin = _pin.substring(0, _pin.length - 1));
    }
  }

  @override
  Widget build(BuildContext context) {
    final complete = _pin.length == 6;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              EditorialPillTag(label: widget.stationTitle, backgroundColor: widget.accent, textColor: BitePilotColors.ink),
              LiveStatusBadge(
                label: complete ? 'UNLOCKED' : '${_pin.length}/6 PIN',
                color: complete ? BitePilotColors.mint : BitePilotColors.butter,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('KITCHEN PIN\nTERMINAL', style: BitePilotTypography.syne(context, size: 26)),
          Text(widget.staffHint, style: BitePilotTypography.body(context, size: 12, color: BitePilotColors.mutedLight)),
          const SizedBox(height: 14),
          EditorialBentoCard(
            backgroundColor: BitePilotColors.ink,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (i) {
                final filled = i < _pin.length;
                return Container(
                  width: 34,
                  height: 44,
                  decoration: BoxDecoration(
                    color: filled ? widget.accent : BitePilotColors.elevatedPill,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: BitePilotColors.alabaster, width: 1.2),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    filled ? '•' : '',
                    style: BitePilotTypography.mono(context, size: 22, color: BitePilotColors.ink),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.55,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ...'123456789'.split('').map((d) => EditorialBentoCard(
                      padding: EdgeInsets.zero,
                      onTap: () => _press(d),
                      child: Center(
                        child: Text(d, style: BitePilotTypography.mono(context, size: 20)),
                      ),
                    )),
                EditorialBentoCard(
                  padding: EdgeInsets.zero,
                  backgroundColor: BitePilotColors.coral,
                  onTap: () => setState(() => _pin = ''),
                  child: Center(
                    child: Text('CLR', style: BitePilotTypography.mono(context, size: 13, color: BitePilotColors.ink)),
                  ),
                ),
                EditorialBentoCard(
                  padding: EdgeInsets.zero,
                  onTap: () => _press('0'),
                  child: Center(
                    child: Text('0', style: BitePilotTypography.mono(context, size: 20)),
                  ),
                ),
                EditorialBentoCard(
                  padding: EdgeInsets.zero,
                  backgroundColor: BitePilotColors.butter,
                  onTap: _backspace,
                  child: const Center(child: Icon(Icons.backspace_outlined, color: BitePilotColors.ink)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// M01_16 - M01_18: Biometric Clock-In, Shift Handoff & 2FA Hardware Key
class M01SecurityControlScreen extends StatefulWidget {
  const M01SecurityControlScreen({
    super.key,
    required this.mode,
    required this.title,
    required this.accent,
  });

  final String mode;
  final String title;
  final Color accent;

  @override
  State<M01SecurityControlScreen> createState() => _M01SecurityControlScreenState();
}

class _M01SecurityControlScreenState extends State<M01SecurityControlScreen> {
  bool _confirmed = false;
  double _drawerCash = 450.0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: widget.mode, backgroundColor: widget.accent, textColor: BitePilotColors.ink),
            LiveStatusBadge(label: _confirmed ? 'LOGGED' : 'PENDING', color: _confirmed ? BitePilotColors.mint : BitePilotColors.coral),
          ],
        ),
        const SizedBox(height: 12),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 14),
        EditorialBentoCard(
          backgroundColor: BitePilotColors.ink,
          child: Row(
            children: [
              const EditorialMascot(kind: MascotKind.radialShiftClock, size: 74),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Devon Reed • Line Cook',
                        style: BitePilotTypography.display(context, size: 16, color: BitePilotColors.alabaster)),
                    Text('Homebase Sync: \$22.00/hr • Grill Station',
                        style: BitePilotTypography.mono(context, size: 11, color: BitePilotColors.mint)),
                    const SizedBox(height: 6),
                    Text('Shift Window: 10:30 AM – 06:30 PM EST',
                        style: BitePilotTypography.body(context, size: 12, color: BitePilotColors.mutedDark)),
                  ],
                ),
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
                  Text('Opening Till Verification', style: BitePilotTypography.body(context, size: 13, weight: FontWeight.w700)),
                  Text('\$${_drawerCash.toStringAsFixed(0)}', style: BitePilotTypography.mono(context, size: 16, color: BitePilotColors.coral)),
                ],
              ),
              Slider(
                value: _drawerCash,
                min: 200,
                max: 800,
                divisions: 12,
                activeColor: BitePilotColors.ink,
                onChanged: (v) => setState(() => _drawerCash = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        EditorialBentoCard(
          backgroundColor: _confirmed ? BitePilotColors.mint : widget.accent,
          showArrow: true,
          onTap: () => setState(() => _confirmed = !_confirmed),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _confirmed ? 'Verified & Synced to Homebase' : 'Tap to Confirm ${widget.mode}',
                style: BitePilotTypography.display(context, size: 17, color: BitePilotColors.ink),
              ),
              Text(
                'Cryptographic timestamp + terminal #02 audit',
                style: BitePilotTypography.body(context, size: 12, color: BitePilotColors.ink),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

List<ScreenSpec> buildM01Part2Screens() => [
      ScreenSpec(
        id: 'm01_09',
        moduleId: 'M01',
        index: 9,
        title: 'Manager SSO & Passkey',
        subtitle: 'FIDO2 hardware passkey & Google Workspace SSO',
        category: 'Role Auth',
        builder: (_) => const M01AuthPasskeyScreen(
          title: 'MANAGER SSO &\nPASSKEY LOGIN',
          subtitle: 'Zero-password authentication for The Daily Grind, NY.',
          badge: 'AUTH 01',
          primaryMethod: 'Continue',
          accent: BitePilotColors.periwinkle,
        ),
      ),
      ScreenSpec(
        id: 'm01_10',
        moduleId: 'M01',
        index: 10,
        title: 'Multi-Store Owner SSO',
        subtitle: 'Cross-location executive token sign-in',
        category: 'Role Auth',
        builder: (_) => const M01AuthPasskeyScreen(
          title: 'EXECUTIVE\nMULTI-STORE SSO',
          subtitle: 'Unlock Astoria, Brooklyn Bistro & LIC ledgers.',
          badge: 'AUTH 02',
          primaryMethod: 'Authorize',
          accent: BitePilotColors.butter,
        ),
      ),
      ScreenSpec(
        id: 'm01_11',
        moduleId: 'M01',
        index: 11,
        title: 'Shift Lead Quick-Switch',
        subtitle: 'Instant manager override without losing open checks',
        category: 'Role Auth',
        builder: (_) => const M01AuthPasskeyScreen(
          title: 'SHIFT LEAD\nQUICK-SWITCH',
          subtitle: 'Preserve active POS cart during manager approval.',
          badge: 'AUTH 03',
          primaryMethod: 'Switch Session',
          accent: BitePilotColors.mint,
        ),
      ),
      ScreenSpec(
        id: 'm01_12',
        moduleId: 'M01',
        index: 12,
        title: 'Payroll & QuickBooks Auth',
        subtitle: 'OAuth2 bridge for US payroll & tip reporting',
        category: 'Role Auth',
        builder: (_) => const M01AuthPasskeyScreen(
          title: 'PAYROLL &\nLEDGER OAUTH',
          subtitle: 'Encrypted sync for QuickBooks, Xero & Homebase.',
          badge: 'AUTH 04',
          primaryMethod: 'Connect',
          accent: BitePilotColors.coral,
        ),
      ),
      ScreenSpec(
        id: 'm01_13',
        moduleId: 'M01',
        index: 13,
        title: '6-Digit Kitchen PIN Pad',
        subtitle: 'Tactile BOH line-cook terminal unlock',
        category: 'Role Auth',
        builder: (_) => const M01PinPadScreen(
          stationTitle: 'BOH KDS #01',
          staffHint: 'Enter 6-digit staff PIN • Marcus Cole (Sous Chef)',
          accent: BitePilotColors.butter,
        ),
      ),
      ScreenSpec(
        id: 'm01_14',
        moduleId: 'M01',
        index: 14,
        title: 'Bar POS Fast PIN',
        subtitle: 'High-speed bartender lock & tab handoff',
        category: 'Role Auth',
        builder: (_) => const M01PinPadScreen(
          stationTitle: 'BAR POS #02',
          staffHint: 'Elena Brooks • Bartender • Tip Pool Active',
          accent: BitePilotColors.coral,
        ),
      ),
      ScreenSpec(
        id: 'm01_15',
        moduleId: 'M01',
        index: 15,
        title: 'Expo & Runner PIN Gate',
        subtitle: 'Quick pass-station bump authorization',
        category: 'Role Auth',
        builder: (_) => const M01PinPadScreen(
          stationTitle: 'EXPO PASS #03',
          staffHint: 'Chloe Park • Expediter • Astoria Kitchen',
          accent: BitePilotColors.mint,
        ),
      ),
      ScreenSpec(
        id: 'm01_16',
        moduleId: 'M01',
        index: 16,
        title: 'Biometric FaceID Clock-In',
        subtitle: 'Anti-buddy-punching FaceID shift punch',
        category: 'Role Auth',
        builder: (_) => const M01SecurityControlScreen(
          mode: 'FACEID CLOCK-IN',
          title: 'BIOMETRIC\nSHIFT CLOCK-IN',
          accent: BitePilotColors.mint,
        ),
      ),
      ScreenSpec(
        id: 'm01_17',
        moduleId: 'M01',
        index: 17,
        title: 'Shift Handoff Verification',
        subtitle: 'Drawer cash count & blind-drop sign-off',
        category: 'Role Auth',
        builder: (_) => const M01SecurityControlScreen(
          mode: 'SHIFT HANDOFF',
          title: 'PM SHIFT HANDOFF\nVERIFICATION',
          accent: BitePilotColors.butter,
        ),
      ),
      ScreenSpec(
        id: 'm01_18',
        moduleId: 'M01',
        index: 18,
        title: '2FA Hardware Key Setup',
        subtitle: 'YubiKey NFC pairing for refund & void overrides',
        category: 'Role Auth',
        builder: (_) => const M01SecurityControlScreen(
          mode: '2FA HARDWARE KEY',
          title: 'YUBIKEY NFC\nREFUND GUARD',
          accent: BitePilotColors.periwinkle,
        ),
      ),
    ];
