import 'package:flutter/material.dart';
import 'models/screen_spec.dart';
import 'screens/m01/m01_registry.dart';
import 'theme/bitepilot_theme.dart';
import 'widgets/editorial_bento_card.dart';

void main() => runApp(const BitePilotFreeSampleApp());

class BitePilotFreeSampleApp extends StatefulWidget {
  const BitePilotFreeSampleApp({super.key});
  @override
  State<BitePilotFreeSampleApp> createState() => _BitePilotFreeSampleAppState();
}

class _BitePilotFreeSampleAppState extends State<BitePilotFreeSampleApp> {
  int _idx = 0;
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    final ScreenSpec current = m01Screens[_idx];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BitePilot AI — 50 Free Mobile Screens (NdroidHub Studio)',
      theme: BitePilotTheme.light(),
      darkTheme: BitePilotTheme.dark(),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: Builder(
        builder: (ctx) => Scaffold(
          appBar: AppBar(
            title: Text('BITEPILOT FREE SAMPLE (${_idx + 1}/50)',
                style: BitePilotTypography.syne(ctx, size: 15)),
            actions: [
              IconButton(
                onPressed: () => setState(() => _isDark = !_isDark),
                icon: Icon(_isDark ? Icons.light_mode : Icons.dark_mode),
              ),
              DropdownButton<int>(
                value: _idx,
                underline: const SizedBox(),
                items: List.generate(
                  m01Screens.length,
                  (i) => DropdownMenuItem(value: i, child: Text(m01Screens[i].id.toUpperCase())),
                ),
                onChanged: (v) => setState(() => _idx = v ?? 0),
              ),
            ],
          ),
          body: Center(
            child: Container(
              width: 412,
              height: 850,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(46),
                border: Border.all(color: BitePilotColors.ink, width: 6),
              ),
              clipBehavior: Clip.antiAlias,
              child: current.builder(ctx),
            ),
          ),
          bottomNavigationBar: const Padding(
            padding: EdgeInsets.all(8.0),
            child: EditorialPillTag(
              label: 'Full 1,000-Screen Kit: ndroidhub.gumroad.com/l/bitepilot-ai-restaurant-ops-ui-kit',
            ),
          ),
        ),
      ),
    );
  }
}
