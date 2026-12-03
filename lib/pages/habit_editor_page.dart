// 习惯编辑表单页：Form 三件套 + validator + 图标/颜色 Wrap 选择
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/habit.dart';
import '../providers/app_state.dart';
import '../services/db_service.dart';

class HabitEditorPage extends StatefulWidget {
  static const routeName = '/habit-editor';
  final Habit? habit;
  const HabitEditorPage({super.key, this.habit});

  @override State<HabitEditorPage> createState() => _State();
}

class _State extends State<HabitEditorPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _targetCtrl = TextEditingController();

  int _selectedIcon = 0;
  int _selectedColor = 0;
  bool _saving = false;

  static const List<String> _icons = ['水', '读', '跑', '画', '乐', '静', '写', '芽', '学', '睡'];
  static const List<Color> _colors = [
    Color(0xFF2F7D6D), Color(0xFF4CAF78), Color(0xFFF0B25A), Color(0xFFE57373),
    Color(0xFF78A0DC), Color(0xFFB48CD2), Color(0xFF45B7D1), Color(0xFF96CEB4),
  ];

  @override
  void initState() {
    super.initState();
    final h = widget.habit;
    if (h != null) {
      _nameCtrl.text = h.name;
      _targetCtrl.text = '${h.targetPerWeek}';
      _selectedIcon = _icons.indexOf(h.icon).clamp(0, _icons.length - 1);
      _selectedColor = _colors.indexWhere((c) => c.value == h.color).clamp(0, _colors.length - 1);
      if (_selectedColor < 0) _selectedColor = 0;
    } else {
      _targetCtrl.text = '7';
    }
  }

  @override void dispose() { _nameCtrl.dispose(); _targetCtrl.dispose(); super.dispose(); }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final h = widget.habit;
      final now = DateFormat('yyyy-MM-dd').format(DateTime.now());
      if (h == null) {
        await DbService.instance.insertHabit(Habit(
          name: _nameCtrl.text.trim(),
          icon: _icons[_selectedIcon],
          color: _colors[_selectedColor].value,
          targetPerWeek: int.parse(_targetCtrl.text),
          createdAt: now,
        ));
      } else {
        await DbService.instance.updateHabit(h.copyWith(
          name: _nameCtrl.text.trim(),
          icon: _icons[_selectedIcon],
          color: _colors[_selectedColor].value,
          targetPerWeek: int.parse(_targetCtrl.text),
        ));
      }
      if (!mounted) return;
      context.read<AppState>().refresh();
      Navigator.pop(context, true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final S = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final editing = widget.habit != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        title: Text(editing ? S.habitEditExisting : S.habitEditNew, style: const TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          TextButton(onPressed: _saving ? null : _save,
            child: Text(S.save, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700))),
        ],
      ),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // 名称
            _label(S.habitName),
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: _inputDecoration(S.habitNameHint),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return S.habitNameEmpty;
                if (v.trim().length > 20) return S.habitNameTooLong;
                return null;
              },
            ),
            const SizedBox(height: 16),

            // 目标
            _label(S.habitTarget),
            TextFormField(
              controller: _targetCtrl,
              keyboardType: TextInputType.number,
              decoration: _inputDecoration(S.habitTargetHint),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return S.habitTargetEmpty;
                final re = RegExp(r'^[1-7]$');
                if (!re.hasMatch(v.trim())) return S.habitTargetInvalid;
                return null;
              },
            ),
            const SizedBox(height: 20),

            // 图标选择
            _label(S.habitIcon),
            Wrap(
              spacing: 10, runSpacing: 10,
              children: List.generate(_icons.length, (i) {
                final sel = i == _selectedIcon;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 42, height: 42,
                    decoration: BoxDecoration(
                      color: sel ? _colors[_selectedIcon].withOpacity(0.15) : theme.cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: sel ? _colors[_selectedIcon] : Colors.grey.shade300, width: sel ? 2 : 1),
                    ),
                    alignment: Alignment.center,
                    child: Text(_icons[i],
                      style: TextStyle(fontSize: 18, color: sel ? _colors[_selectedIcon] : Colors.grey.shade700, fontWeight: FontWeight.w600)),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),

            // 颜色选择
            _label(S.habitColor),
            Wrap(
              spacing: 12, runSpacing: 12,
              children: List.generate(_colors.length, (i) {
                final sel = i == _selectedColor;
                return GestureDetector(
                  onTap: () => setState(() => _selectedColor = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 42, height: 42,
                    decoration: BoxDecoration(
                      color: _colors[i],
                      shape: BoxShape.circle,
                      border: Border.all(color: sel ? Colors.black : Colors.transparent, width: sel ? 3 : 0),
                    ),
                    child: sel ? const Icon(Icons.check, color: Colors.white, size: 22) : null,
                  ),
                );
              }),
            ),
            const SizedBox(height: 32),

            // 保存大按钮
            SizedBox(
              height: 54,
              child: FilledButton(
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                child: _saving
                    ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : Text(editing ? S.saveEdit : S.saveHabit, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String t) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(t, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)));

  InputDecoration _inputDecoration(String hint) => InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.5),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
  );
}
