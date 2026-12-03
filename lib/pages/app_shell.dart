// IndexedStack + NavigationBar：保持各 Tab 状态
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../l10n/generated/app_localizations.dart';
import 'home_page.dart';
import 'focus_page.dart';
import 'habits_page.dart';
import 'stats_page.dart';
import 'profile_page.dart';

class AppShell extends StatefulWidget {
  static const routeName = '/shell';
  const AppShell({super.key});

  @override State<AppShell> createState() => _State();
}

class _State extends State<AppShell> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppState>().setTabCallback = (i) => setState(() => _index = i);
    });
  }

  @override
  Widget build(BuildContext context) {
    final S = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final tabs = [
      _Tab(Icons.home_rounded, S.tabToday),
      _Tab(Icons.timer_rounded, S.tabFocus),
      _Tab(Icons.list_alt_rounded, S.tabHabits),
      _Tab(Icons.bar_chart_rounded, S.tabStats),
      _Tab(Icons.person_rounded, S.tabProfile),
    ];
    return Scaffold(
      body: IndexedStack(
        index: _index,
        sizing: StackFit.expand,
        children: const [
          HomePage(), FocusPage(), HabitsPage(), StatsPage(), ProfilePage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: theme.colorScheme.surface,
        destinations: List.generate(tabs.length, (i) {
          final t = tabs[i];
          return NavigationDestination(icon: Icon(t.icon), label: t.label);
        }),
      ),
    );
  }
}

class _Tab {
  final IconData icon;
  final String label;
  const _Tab(this.icon, this.label);
}
