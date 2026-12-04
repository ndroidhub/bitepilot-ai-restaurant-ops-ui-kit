import 'package:flutter/material.dart';
import '../../models/screen_spec.dart';
import '../../theme/bitepilot_theme.dart';
import '../../widgets/editorial_bento_card.dart';

/// M01_31 - M01_34: Staff Role Matrix
class M01StaffRoleMatrixScreen extends StatefulWidget {
  const M01StaffRoleMatrixScreen({
    super.key,
    required this.title,
    required this.accent,
  });

  final String title;
  final Color accent;

  @override
  State<M01StaffRoleMatrixScreen> createState() => _M01StaffRoleMatrixScreenState();
}

class _M01StaffRoleMatrixScreenState extends State<M01StaffRoleMatrixScreen> {
  int _selectedRole = 0;
  final _roles = ['GM', 'Sous Chef', 'Line Cook', 'Bartender', 'Expediter'];
  final Map<String, bool> _perms = {
    'Void & Comp Orders': true,
    'Edit Tip Pool': false,
    'View Live P&L': true,
    '86 Menu Items': true,
    'Export Homebase Payroll': false,
  };

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialPillTag(label: 'RBAC MATRIX', backgroundColor: widget.accent, textColor: BitePilotColors.ink),
            const LiveStatusBadge(label: '5 ROLES', color: BitePilotColors.mint),
          ],
        ),
        const SizedBox(height: 12),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(_roles.length, (i) {
              final active = i == _selectedRole;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: EditorialPillTag(
                  label: _roles[i],
                  backgroundColor: active ? BitePilotColors.ink : BitePilotColors.alabaster,
                  textColor: active ? BitePilotColors.alabaster : BitePilotColors.ink,
                  onTap: () => setState(() => _selectedRole = i),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 14),
        ..._perms.entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: EditorialBentoCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.key, style: BitePilotTypography.body(context, size: 13, weight: FontWeight.w700)),
                    Switch(
                      value: e.value,
                      activeTrackColor: BitePilotColors.mint,
                      activeThumbColor: BitePilotColors.ink,
                      onChanged: (v) => setState(() => _perms[e.key] = v),
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

/// M01_35 - M01_42: POS Terminal Pairing, Printer IP Diagnostics, Offline Edge-Sync & Kitchen Routing
class M01HardwareSyncScreen extends StatefulWidget {
  const M01HardwareSyncScreen({
    super.key,
    required this.badge,
    required this.title,
    required this.accent,
    required this.items,
  });

  final String badge;
  final String title;
  final Color accent;
  final List<Map<String, String>> items;

  @override
  State<M01HardwareSyncScreen> createState() => _M01HardwareSyncScreenState();
}

class _M01HardwareSyncScreenState extends State<M01HardwareSyncScreen> {
  bool _offlineEdge = true;
  int _testingIdx = -1;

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
              label: _offlineEdge ? 'EDGE SYNC ON' : 'CLOUD ONLY',
              color: _offlineEdge ? BitePilotColors.mint : BitePilotColors.butter,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(widget.title, style: BitePilotTypography.syne(context, size: 25)),
        const SizedBox(height: 14),
        EditorialBentoCard(
          backgroundColor: BitePilotColors.ink,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Offline Edge-Sync Mode', style: BitePilotTypography.display(context, size: 16, color: BitePilotColors.alabaster)),
                  Text('Queue Toast/Square tickets locally on LAN', style: BitePilotTypography.body(context, size: 11, color: BitePilotColors.mutedDark)),
                ],
              ),
              Switch(
                value: _offlineEdge,
                activeTrackColor: BitePilotColors.mint,
                activeThumbColor: BitePilotColors.ink,
                onChanged: (v) => setState(() => _offlineEdge = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(widget.items.length, (i) {
          final item = widget.items[i];
          final tested = _testingIdx == i;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: EditorialBentoCard(
              backgroundColor: tested ? widget.accent : null,
              onTap: () => setState(() => _testingIdx = i),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['name']!, style: BitePilotTypography.display(context, size: 15, color: tested ? BitePilotColors.ink : null)),
                        Text(item['meta']!, style: BitePilotTypography.mono(context, size: 11, color: tested ? BitePilotColors.ink : BitePilotColors.mutedLight)),
                      ],
                    ),
                  ),
                  EditorialPillTag(
                    label: tested ? 'PING 4ms' : item['status']!,
                    backgroundColor: tested ? BitePilotColors.mint : BitePilotColors.alabaster,
                    textColor: BitePilotColors.ink,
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

List<ScreenSpec> buildM01Part4Screens() => [
      ScreenSpec(
        id: 'm01_31',
        moduleId: 'M01',
        index: 31,
        title: 'Staff Role Matrix',
        subtitle: 'GM, Sous Chef, Line Cook, Bartender & Expo RBAC',
        category: 'Staff & Hardware',
        builder: (_) => const M01StaffRoleMatrixScreen(title: 'STAFF ROLE &\nPERMISSION MATRIX', accent: BitePilotColors.periwinkle),
      ),
      ScreenSpec(
        id: 'm01_32',
        moduleId: 'M01',
        index: 32,
        title: 'Manager Void Approvals',
        subtitle: 'Comp limits & dual-approval thresholds',
        category: 'Staff & Hardware',
        builder: (_) => const M01StaffRoleMatrixScreen(title: 'VOID & COMP\nAPPROVAL RULES', accent: BitePilotColors.coral),
      ),
      ScreenSpec(
        id: 'm01_33',
        moduleId: 'M01',
        index: 33,
        title: 'Bar & Espresso Permissions',
        subtitle: 'Tab transfer & liquor spill-log permissions',
        category: 'Staff & Hardware',
        builder: (_) => const M01StaffRoleMatrixScreen(title: 'BAR & ESPRESSO\nACCESS CONTROL', accent: BitePilotColors.butter),
      ),
      ScreenSpec(
        id: 'm01_34',
        moduleId: 'M01',
        index: 34,
        title: 'Homebase Roster Sync',
        subtitle: 'Role-to-wage mapping for US payroll',
        category: 'Staff & Hardware',
        builder: (_) => const M01StaffRoleMatrixScreen(title: 'HOMEBASE ROSTER\nROLE SYNC', accent: BitePilotColors.mint),
      ),
      ScreenSpec(
        id: 'm01_35',
        moduleId: 'M01',
        index: 35,
        title: 'POS Terminal Pairing',
        subtitle: 'iPad Pro & Toast Flex LAN pairing',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: 'POS PAIRING',
          title: 'POS TERMINAL\nPAIRING',
          accent: BitePilotColors.butter,
          items: [
            {'name': 'Front Counter iPad #01', 'meta': '192.168.10.21 • Square Reader', 'status': 'ONLINE'},
            {'name': 'Bar Terminal #02', 'meta': '192.168.10.22 • Tap-to-Pay', 'status': 'ONLINE'},
            {'name': 'Patio Handheld #03', 'meta': 'Wi-Fi 6E • Mesh Node B', 'status': 'READY'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_36',
        moduleId: 'M01',
        index: 36,
        title: 'Printer IP Diagnostics',
        subtitle: 'Epson TM-T88VII thermal & kitchen impact ping',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: 'PRINTER DIAG',
          title: 'THERMAL PRINTER\nIP DIAGNOSTICS',
          accent: BitePilotColors.coral,
          items: [
            {'name': 'Hot Line Impact #1', 'meta': '192.168.10.101:9100 • Paper OK', 'status': 'TEST'},
            {'name': 'Cold Prep Thermal #2', 'meta': '192.168.10.102:9100 • 80mm', 'status': 'TEST'},
            {'name': 'Espresso Sticker #3', 'meta': '192.168.10.103:9100 • Sticky', 'status': 'TEST'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_37',
        moduleId: 'M01',
        index: 37,
        title: 'Offline Edge-Sync Mode',
        subtitle: 'Local SQLite queue & peer-to-peer mesh failover',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: 'EDGE FAILOVER',
          title: 'OFFLINE EDGE-SYNC\nFAILOVER',
          accent: BitePilotColors.mint,
          items: [
            {'name': 'Local Mesh Primary', 'meta': '0 queued checks • 12ms RTT', 'status': 'ACTIVE'},
            {'name': 'LTE Backup Modem', 'meta': 'T-Mobile Business • Standby', 'status': 'ARMED'},
            {'name': 'Offline Card Vault', 'meta': 'Encrypted EMV tokens (24h cap)', 'status': 'READY'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_38',
        moduleId: 'M01',
        index: 38,
        title: 'Kitchen Station Routing',
        subtitle: 'Grill, Fryer, Salad & Pastry ticket routing',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: 'KDS ROUTING',
          title: 'KITCHEN STATION\nROUTING MAP',
          accent: BitePilotColors.periwinkle,
          items: [
            {'name': 'Grill & Sear KDS', 'meta': 'Burgers, Steaks • Avg 7.2m', 'status': 'ROUTED'},
            {'name': 'Garde Manger / Salad', 'meta': 'Bowls, Apps • Avg 4.1m', 'status': 'ROUTED'},
            {'name': 'Expo Master Screen', 'meta': 'All tickets consolidated', 'status': 'MASTER'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_39',
        moduleId: 'M01',
        index: 39,
        title: 'DoorDash Tablet Bridge',
        subtitle: 'Direct API injection into KDS without extra tablets',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: '3PD BRIDGE',
          title: 'DOORDASH & UBER\nDIRECT BRIDGE',
          accent: BitePilotColors.coral,
          items: [
            {'name': 'DoorDash Drive API', 'meta': 'Auto-accept ON • 14m prep pad', 'status': 'SYNCED'},
            {'name': 'UberEats Webhook', 'meta': '86-Sync active • Astoria', 'status': 'SYNCED'},
            {'name': 'Courier Pickup Display', 'meta': 'Lobby TV #01 • HDMI', 'status': 'LIVE'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_40',
        moduleId: 'M01',
        index: 40,
        title: 'Cash Drawer & Scale Sync',
        subtitle: 'APG USB cash drawer & deli tare scale',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: 'PERIPHERALS',
          title: 'CASH DRAWER &\nSCALE SYNC',
          accent: BitePilotColors.butter,
          items: [
            {'name': 'Till #01 Kick Solenoid', 'meta': 'RJ12 via Epson TM-T88', 'status': 'LOCKED'},
            {'name': 'Coffee Bean Scale', 'meta': 'Bluetooth BLE • 0.1g precision', 'status': 'PAIRED'},
            {'name': 'Barcode Labeler', 'meta': 'Prep FIFO date stickers', 'status': 'READY'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_41',
        moduleId: 'M01',
        index: 41,
        title: 'Caller ID & Waitlist SMS',
        subtitle: 'Twilio SMS table-ready alerts for NY diners',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: 'HOST STAND',
          title: 'HOST STAND SMS\n& WAITLIST SYNC',
          accent: BitePilotColors.mint,
          items: [
            {'name': 'Hostess iPad Stand', 'meta': '192.168.10.29 • Battery 92%', 'status': 'LIVE'},
            {'name': 'SMS Table-Ready Gate', 'meta': '+1 (212) 555-0194 • Verified', 'status': 'ACTIVE'},
            {'name': 'Google Reserve Sync', 'meta': 'Instant 2-top & 4-top slots', 'status': 'SYNCED'},
          ],
        ),
      ),
      ScreenSpec(
        id: 'm01_42',
        moduleId: 'M01',
        index: 42,
        title: 'Bump Bar & KDS Keymap',
        subtitle: '10-key physical bump bar shortcut mapping',
        category: 'Staff & Hardware',
        builder: (_) => const M01HardwareSyncScreen(
          badge: 'BUMP BAR',
          title: 'KDS BUMP BAR\nKEYMAP',
          accent: BitePilotColors.periwinkle,
          items: [
            {'name': 'Key 1: Bump Ticket', 'meta': 'USB HID • Instant Expo Ping', 'status': 'BOUND'},
            {'name': 'Key 2: Recall Last', 'meta': 'Restores bumped check (30m)', 'status': 'BOUND'},
            {'name': 'Key 5: All-Day Summary', 'meta': 'Toggles prep count overlay', 'status': 'BOUND'},
          ],
        ),
      ),
    ];
