// 空态（淡入）+ 加载小圆点（循环动画 completed→reverse）+ 错误态
import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';

class EmptyState extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Widget? action;
  const EmptyState({super.key, required this.title, this.subtitle, this.icon = Icons.inbox_rounded, this.action});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        builder: (_, t, __) {
          return Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(0, (1 - t) * 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 88, height: 88,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, size: 42, color: Theme.of(context).colorScheme.primary.withOpacity(0.6)),
                  ),
                  const SizedBox(height: 16),
                  Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 6),
                    Text(subtitle!, style: TextStyle(fontSize: 12, color: Colors.grey.shade500), textAlign: TextAlign.center),
                  ],
                  if (action != null) ...[const SizedBox(height: 16), action!],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class LoadingDots extends StatefulWidget {
  const LoadingDots({super.key});
  @override State<LoadingDots> createState() => _State();
}

class _State extends State<LoadingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed) _c.reverse();
      else if (s == AnimationStatus.dismissed) _c.forward();
    });
    _c.forward();
  }

  @override void dispose() { _c.dispose(); super.dispose(); }

  @override Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        return AnimatedBuilder(
          animation: _c,
          builder: (_, __) {
            final v = (_c.value + i * 0.15) % 1.0;
            return Container(
              width: 8, height: 8, margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(color: base.withOpacity(0.3 + 0.7 * v), shape: BoxShape.circle),
            );
          },
        );
      }),
    );
  }
}

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const ErrorView({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.orangeAccent),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade700)),
            if (onRetry != null) ...[
              const SizedBox(height: 12),
              FilledButton.tonal(onPressed: onRetry!, child: Text(AppLocalizations.of(context)!.retry)),
            ],
          ],
        ),
      ),
    );
  }
}
