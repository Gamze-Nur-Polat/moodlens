import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../models/mood_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'journal_edit_screen.dart';

class JournalDetailScreen extends ConsumerWidget {
  const JournalDetailScreen({super.key, required this.entryId});
  final String entryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref
        .watch(journalsProvider)
        .whenData((all) => all.where((e) => e.id == entryId).firstOrNull);
    final entry = value.value;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Günlük kaydı'),
        actions: [
          if (entry != null) ...[
            IconButton(
              tooltip: 'Düzenle',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () =>
                  openScreen(context, JournalEditScreen(entry: entry)),
            ),
            IconButton(
              tooltip: 'Sil',
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                if (!await confirm(context, 'Bu kayıt silinsin mi?')) return;
                if (!context.mounted) return;
                final ok = await runAction(
                  context,
                  () => ref.read(moodRepositoryProvider).deleteEntry(entry),
                  success: 'Kayıt silindi.',
                );
                if (ok && context.mounted) Navigator.pop(context);
              },
            ),
          ],
        ],
      ),
      body: PageBody(
        child: AsyncView(
          value: value,
          isEmpty: (e) => e == null,
          emptyMessage: 'Kayıt bulunamadı.',
          onRetry: () => ref.invalidate(journalsProvider),
          builder: (e) => JournalContent(entry: e!),
        ),
      ),
    );
  }
}

/// Danışanın ve danışmanın ortak kullandığı salt okunur görünüm.
class JournalContent extends ConsumerWidget {
  const JournalContent({super.key, required this.entry});
  final JournalEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emotion = ref.watch(emotionByIdProvider(entry.emotionId));
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(emotion.emoji, style: const TextStyle(fontSize: 56)),
        Text(
          entry.title.isEmpty ? emotion.label : entry.title,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          '${emotion.label} · Yoğunluk ${entry.intensity}/5 · ${formatDateTime(entry.createdAt)}',
        ),
        const SizedBox(height: 16),
        Text(entry.content.isEmpty ? 'Not eklenmemiş.' : entry.content),
        const SizedBox(height: 24),
        Text(
          entry.isShared
              ? 'Danışmanla paylaşılıyor.'
              : 'Bu kaydı yalnızca sen görüyorsun.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
