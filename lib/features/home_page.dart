import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/store.dart';
import '../core/strings.dart';
import 'info_tab.dart';
import 'study_tab.dart';
import 'practice_tab.dart';
import 'settings_tab.dart';
import 'stats_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.store, this.initialTab = 0});
  final Store store;
  final int initialTab;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late int tab = widget.initialTab;
  DateTime? _lastBackPress;
  S get s => S(widget.store.locale);
  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final st = widget.store;
    final pages = [
      StudyTab(store: st, s: s),
      PracticeTab(store: st, s: s),
      StatsTab(store: st, s: s),
      InfoTab(s: s),
      SettingsTab(store: st, s: s, onChanged: refresh),
    ];
    return Directionality(
      textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          if (tab != 0) {
            setState(() => tab = 0);
            return;
          }
          // Double-press back to exit on home (RoidNet standard, all apps).
          final now = DateTime.now();
          if (_lastBackPress == null ||
              now.difference(_lastBackPress!) > const Duration(seconds: 2)) {
            _lastBackPress = now;
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Text(s.t('press_back_again')),
                  duration: const Duration(seconds: 2),
                ),
              );
          } else {
            SystemNavigator.pop();
          }
        },
        child: Scaffold(
        appBar: AppBar(title: Text(s.t('app_name'))),
        body: SafeArea(child: pages[tab]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.school),
              label: s.t('tab_learn'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.quiz),
              label: s.t('tab_practice'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.insights),
              label: s.t('tab_stats'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu_book),
              label: s.t('tab_info'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings),
              label: s.t('tab_settings'),
            ),
          ],
        ),
      ),
        ),
      ),
    );
  }
}
