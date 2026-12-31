import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../models/mood_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'journal_detail_screen.dart';
import 'journal_edit_screen.dart';
import 'stats_screen.dart';

class JournalListScreen extends ConsumerStatefulWidget {
  const JournalListScreen({super.key});

  @override
  ConsumerState<JournalListScreen> createState() => _JournalListScreenState();
}

class _JournalListScreenState extends ConsumerState<JournalListScreen> {
  String _query = '';
  String? _emotion;

  bool _matches(JournalEntry e) {
    if (_emotion != null && e.emotionId != _emotion) return false;
    final q = normalizeForSearch(_query.trim());
    return q.isEmpty ||
        normalizeForSearch('${e.title} ${e.content}').contains(q);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Duygu günlüğü'),
      actions: [
        IconButton(
          tooltip: 'İstatistikler',
          icon: const Icon(Icons.bar_chart),
          onPressed: () => openScreen(context, const StatsScreen()),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      heroTag: null,
      onPressed: () => openScreen(context, const JournalEditScreen()),
      icon: const Icon(Icons.add),
      label: const Text('Kayıt ekle'),
    ),
    body: PageBody(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Günlükte ara',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final e in ref.watch(emotionTypesProvider))
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text('${e.emoji} ${e.label}'),
                      selected: _emotion == e.id,
                      onSelected: (on) =>
                          setState(() => _emotion = on ? e.id : null),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: AsyncView(
              value: ref
                  .watch(journalsProvider)
                  .whenData((all) => all.where(_matches).toList()),
              isEmpty: (items) => items.isEmpty,
              emptyMessage: _query.isEmpty && _emotion == null
                  ? 'Henüz günlük kaydın yok.'
                  : 'Aramana uyan kayıt yok.',
              onRetry: () => ref.invalidate(journalsProvider),
              builder: (items) => ListView.builder(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: items.length,
                itemBuilder: (context, i) => JournalTile(
                  entry: items[i],
                  onTap: () => openScreen(
                    context,
                    JournalDetailScreen(entryId: items[i].id),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class JournalTile extends ConsumerWidget {
  const JournalTile({super.key, required this.entry, this.onTap});
  final JournalEntry entry;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emotion = ref.watch(emotionByIdProvider(entry.emotionId));
    return ListTile(
      leading: Text(emotion.emoji, style: const TextStyle(fontSize: 28)),
      title: Text(entry.title.isEmpty ? emotion.label : entry.title),
      subtitle: Text(formatDateTime(entry.createdAt)),
      trailing: entry.isShared
          ? const Tooltip(
              message: 'Danışmanla paylaşıldı',
              child: Icon(Icons.share_outlined, size: 20),
            )
          : null,
      onTap: onTap,
    );
  }
}
