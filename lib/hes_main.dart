import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'assimilis/hes/hes_alerts.dart';
import 'assimilis/hes/hes_view.dart';
import 'assimilis/links/hermes_link.dart';
import 'assimilis/reminders.dart';
import 'hub/brand.dart';

/// Standalone HES Mobile entry point (`flutter build apk --flavor hes -t lib/hes_main.dart`).
/// Runs as its own app (`com.assimilis.hes`) with Manhwa [ SYSTEM ] alerts and VPS sync.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await Reminders.instance.init();
  await HesAlerts.instance.init();
  runApp(const HesMobileApp());
}

class HesMobileApp extends StatelessWidget {
  const HesMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HES',
      debugShowCheckedModeBanner: false,
      theme: AssimilisBrand.theme(),
      home: const _HesShell(),
    );
  }
}

class _HesShell extends StatefulWidget {
  const _HesShell();
  @override
  State<_HesShell> createState() => _HesShellState();
}

class _HesShellState extends State<_HesShell> {
  Future<void> _connectVps() async {
    final url = TextEditingController(text: await HermesLink.instance.url);
    final pw = TextEditingController();
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AssimilisBrand.graphite,
        title: Text('[ SYSTEM ] VPS LINK', style: AssimilisBrand.display(16, w: FontWeight.w700)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Connect to your Assimilis V2 server for live XP, quests & Manhwa alerts.',
              style: AssimilisBrand.body(12, color: AssimilisBrand.muted)),
          const SizedBox(height: 12),
          TextField(controller: url, decoration: const InputDecoration(labelText: 'Server URL (e.g. https://elevedenbot.tech)')),
          const SizedBox(height: 8),
          TextField(controller: pw, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              await HermesLink.instance.configure(url.text, pw.text);
              if (ctx.mounted) Navigator.pop(ctx);
              if (mounted) await HesAlerts.instance.syncPings(context: context);
            },
            child: const Text('Connect'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const HesView(),
        Positioned(
          right: 12,
          bottom: 16,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton.small(
                heroTag: 'hes_vps',
                backgroundColor: AssimilisBrand.surface,
                foregroundColor: AssimilisBrand.violetSoft,
                tooltip: 'Connect VPS',
                onPressed: _connectVps,
                child: const Icon(Icons.cloud_sync_rounded),
              ),
              const SizedBox(width: 8),
              FloatingActionButton.small(
                heroTag: 'hes_alert',
                backgroundColor: AssimilisBrand.surface,
                foregroundColor: AssimilisBrand.red,
                tooltip: 'Test [ SYSTEM ] Alert',
                onPressed: () => HesSystemPopup.show(
                  context,
                  tag: 'DAILY QUEST',
                  title: 'STRENGTH TRAINING',
                  body: 'Your HES directives are active on this device. Complete today\'s quests to avoid penalty.',
                ),
                child: const Icon(Icons.bolt_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
