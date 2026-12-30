import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/errors.dart';
import '../models/mood_models.dart';
import '../providers/providers.dart';

/// Loading, Error ve Empty durumlarını tüm ekranlarda aynı biçimde gösterir.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.value,
    required this.builder,
    this.isEmpty,
    this.emptyMessage = 'Henüz kayıt yok.',
    this.onRetry,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) builder;
  final bool Function(T data)? isEmpty;
  final String emptyMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => value.when(
    loading: () => const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: CircularProgressIndicator(),
      ),
    ),
    error: (e, _) => MessageView(
      icon: Icons.error_outline,
      message: friendlyError(e),
      actionLabel: onRetry == null ? null : 'Tekrar dene',
      onAction: onRetry,
    ),
    data: (data) => (isEmpty?.call(data) ?? false)
        ? MessageView(icon: Icons.inbox_outlined, message: emptyMessage)
        : builder(data),
  );
}

class MessageView extends StatelessWidget {
  const MessageView({
    super.key,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: Theme.of(context).colorScheme.outline),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          if (actionLabel != null) ...[
            const SizedBox(height: 16),
            OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    ),
  );
}

/// Geniş ekranlarda içeriği ortalar, dar ekranlarda tam genişlik kullanır.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: child,
      ),
    ),
  );
}

void showMessage(BuildContext context, String message) =>
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

/// İşlemi çalıştırır, sonucu kullanıcıya bildirir. Başarılıysa true döner.
Future<bool> runAction(
  BuildContext context,
  Future<void> Function() action, {
  String? success,
}) async {
  String? message = success;
  var ok = true;
  try {
    await action().timeout(const Duration(seconds: 20));
  } on TimeoutException {
    ok = false;
    message = 'Sunucuya ulaşılamadı. İnternet bağlantınızı kontrol edin.';
  } catch (e) {
    ok = false;
    message = friendlyError(e);
  }
  if (context.mounted && message != null) showMessage(context, message);
  return ok;
}

Future<bool> confirm(BuildContext context, String question) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(question),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Onayla'),
          ),
        ],
      ),
    ) ??
    false;

Future<DateTime?> pickDateTime(
  BuildContext context, {
  DateTime? initial,
}) async {
  final now = DateTime.now();
  final start = initial != null && initial.isAfter(now) ? initial : now;
  final date = await showDatePicker(
    context: context,
    initialDate: start,
    firstDate: now,
    lastDate: now.add(const Duration(days: 365)),
  );
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(start),
  );
  if (time == null) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

void openScreen(BuildContext context, Widget screen) =>
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => screen));

class EmotionPicker extends ConsumerWidget {
  const EmotionPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Wrap(
    spacing: 8,
    runSpacing: 4,
    children: [
      for (final e in ref.watch(emotionTypesProvider))
        ChoiceChip(
          label: Text('${e.emoji} ${e.label}'),
          selected: e.id == selected,
          onSelected: (_) => onSelected(e.id),
        ),
    ],
  );
}

/// Duygu dağılımını yatay çubuklarla gösterir.
class EmotionBars extends ConsumerWidget {
  const EmotionBars({super.key, required this.counts});
  final Map<String, int> counts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = counts.values.fold(0, (a, b) => a + b);
    final types = [
      for (final e in ref.watch(emotionTypesProvider))
        if ((counts[e.id] ?? 0) > 0) e,
    ]..sort((a, b) => counts[b.id]!.compareTo(counts[a.id]!));
    return Column(
      children: [
        for (final EmotionType e in types)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                SizedBox(width: 112, child: Text('${e.emoji} ${e.label}')),
                Expanded(
                  child: LinearProgressIndicator(
                    value: counts[e.id]! / total,
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(6),
                    color: Color(e.color),
                  ),
                ),
                SizedBox(
                  width: 72,
                  child: Text(
                    '${counts[e.id]} (%${(counts[e.id]! * 100 / total).round()})',
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
