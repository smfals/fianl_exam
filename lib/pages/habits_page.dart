// 习惯列表：ListView.builder + GestureDetector 单击/双击/长按 + 筛选
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/habit.dart';
import '../providers/app_state.dart';
import '../services/db_service.dart';
import '../widgets/habit_card.dart';
import '../widgets/state_views.dart';
import 'habit_editor_page.dart';

class HabitsPage extends StatefulWidget {
  const HabitsPage({super.key});
  @override State<HabitsPage> createState() => _State();
}

class _State extends State<HabitsPage> {
  List<Habit> _habits = [];
  Set<int> _doneToday = {};
  bool _loading = true;
  String _filter = 'all';  // all / done / todo

  @override void initState() { super.initState(); _load(); }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<AppState>().addListener(_onAppChanged);
  }
  @override void dispose() { context.read<AppState>().removeListener(_onAppChanged); super.dispose(); }
  void _onAppChanged() => _load();

  Future<void> _load() async {
    final list = await DbService.instance.listHabits();
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final done = <int>{};
    for (final h in list) {
      if (await DbService.instance.isCompletedToday(h.id!, today)) done.add(h.id!);
    }
    if (!mounted) return;
    setState(() { _habits = list; _doneToday = done; _loading = false; });
  }

  List<Habit> get _displayed {
    switch (_filter) {
      case 'done': return _habits.where((h) => _doneToday.contains(h.id)).toList();
      case 'todo': return _habits.where((h) => !_doneToday.contains(h.id)).toList();
      default: return _habits;
    }
  }

  Future<void> _toggle(int id) async {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    await DbService.instance.toggleHabitRecord(id, today);
    setState(() {
      if (_doneToday.contains(id)) _doneToday.remove(id); else _doneToday.add(id);
    });
    // 刷新习惯对象（连续天数可能变了）
    await _load();
    if (!mounted) return;
    context.read<AppState>().refresh();
  }

  Future<void> _edit(Habit h) async {
    final changed = await Navigator.pushNamed(context, HabitEditorPage.routeName, arguments: h);
    if (changed == true) await _load();
  }

  void _onLongPress(Habit h) {
    final S = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            ListTile(leading: const Icon(Icons.edit_outlined), title: Text(S.habitsEditAction),
              onTap: () { Navigator.pop(c); _edit(h); }),
            ListTile(leading: const Icon(Icons.delete_outline, color: Colors.redAccent), title: Text(S.habitsDeleteAction, style: const TextStyle(color: Colors.redAccent)),
              onTap: () async {
                Navigator.pop(c);
                final ok = await showDialog<bool>(context: context, builder: (dc) => AlertDialog(
                  title: Text(S.habitsDeleteTitle), content: Text(S.habitsConfirmDelete(h.name)),
                  actions: [TextButton(onPressed: () => Navigator.pop(dc, false), child: Text(S.cancel)),
                    FilledButton(style: FilledButton.styleFrom(backgroundColor: Colors.redAccent), onPressed: () => Navigator.pop(dc, true), child: Text(S.delete))],
                ));
                if (ok == true) { await DbService.instance.deleteHabit(h.id!); await _load(); if (mounted) context.read<AppState>().refresh(); }
              }),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final S = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final displayed = _displayed;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        title: Text(S.habitsTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.pushNamed(context, HabitEditorPage.routeName);
          await _load();
        },
        icon: const Icon(Icons.add_rounded),
        label: Text(S.habitsNew),
      ),
      body: _loading
          ? const Center(child: LoadingDots())
          : Column(children: [
              // 筛选 chips
              SizedBox(height: 44, child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final key = ['all', 'todo', 'done'][i];
                  final label = [S.habitsFilterAll, S.habitsFilterUndone, S.habitsFilterDone][i];
                  final sel = _filter == key;
                  return ChoiceChip(
                    label: Text(label), selected: sel,
                    onSelected: (_) => setState(() => _filter = key),
                    selectedColor: theme.colorScheme.primary.withOpacity(0.15),
                    labelStyle: TextStyle(color: sel ? theme.colorScheme.primary : Colors.grey.shade600, fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  );
                },
              )),
              const SizedBox(height: 6),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _load,
                  child: displayed.isEmpty
                      ? ListView(children: [SizedBox(height: MediaQuery.of(context).size.height * 0.35, child: EmptyState(title: _habits.isEmpty ? S.habitsEmptyNew : S.habitsFilterEmpty, icon: Icons.list_alt_outlined,
                          subtitle: _habits.isEmpty ? S.habitsEmptyNewHint : S.habitsFilterEmptyHint))])
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          itemCount: displayed.length + 1,   // +1 底部留白
                          itemBuilder: (_, i) {
                            if (i == displayed.length) return const SizedBox(height: 120);
                            final h = displayed[i];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: HabitCard(
                                habit: h,
                                isCompleted: _doneToday.contains(h.id),
                                onTap: () => _toggle(h.id!),
                                onDoubleTap: () => _edit(h),
                                onLongPress: () => _onLongPress(h),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ]),
    );
  }
}
