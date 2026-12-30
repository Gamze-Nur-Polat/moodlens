import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../models/user_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../journal/journal_detail_screen.dart';
import '../journal/journal_list_screen.dart';
import '../journal/stats_screen.dart';
import 'task_edit_screen.dart';

class ClientDetailScreen extends ConsumerWidget {
  const ClientDetailScreen({super.key, required this.client});
  final ClientAssignment client;

  Future<void> _addNote(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    final content = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Seans notu'),
        content: TextField(
          controller: controller,
          autofocus: true,
          minLines: 4,
          maxLines: 8,
          maxLength: 5000,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
    if (content == null || content.trim().isEmpty || !context.mounted) return;
    await runAction(
      context,
      () => ref.read(careRepositoryProvider).addSessionNote(client, content),
      success: 'Not kaydedildi.',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = client.clientId;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(client.clientName),
          actions: [
            IconButton(
              tooltip: 'Görev ver',
              icon: const Icon(Icons.add_task),
              onPressed: () =>
                  openScreen(context, TaskEditScreen(client: client)),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Özet'),
              Tab(text: 'Günlükler'),
              Tab(text: 'Notlarım'),
            ],
          ),
        ),
        body: PageBody(
          child: TabBarView(
            children: [
              AsyncView(
                value: ref.watch(sharedMoodsProvider(id)),
                isEmpty: (moods) => moods.isEmpty,
                emptyMessage: 'Danışan henüz kayıt paylaşmadı.',
                onRetry: () => ref.invalidate(sharedMoodsProvider(id)),
                builder: (moods) => ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Text('Yalnızca paylaşılan kayıtlar gösterilir.'),
                    const SizedBox(height: 16),
                    MoodSummary(moods: moods),
                  ],
                ),
              ),
              AsyncView(
                value: ref.watch(sharedJournalsProvider(id)),
                isEmpty: (items) => items.isEmpty,
                emptyMessage: 'Danışan henüz günlük paylaşmadı.',
                onRetry: () => ref.invalidate(sharedJournalsProvider(id)),
                builder: (items) => ListView(
                  children: [
                    for (final e in items)
                      JournalTile(
                        entry: e,
                        onTap: () => openScreen(
                          context,
                          Scaffold(
                            appBar: AppBar(title: Text(client.clientName)),
                            body: PageBody(child: JournalContent(entry: e)),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: OutlinedButton.icon(
                      onPressed: () => _addNote(context, ref),
                      icon: const Icon(Icons.note_add_outlined),
                      label: const Text('Not ekle'),
                    ),
                  ),
                  Expanded(
                    child: AsyncView(
                      value: ref.watch(sessionNotesProvider(id)),
                      isEmpty: (items) => items.isEmpty,
                      emptyMessage: 'Not yok. Notları yalnızca siz görürsünüz.',
                      onRetry: () => ref.invalidate(sessionNotesProvider(id)),
                      builder: (items) => ListView(
                        children: [
                          for (final n in items)
                            ListTile(
                              title: Text(n.content),
                              subtitle: Text(formatDateTime(n.createdAt)),
                              trailing: IconButton(
                                tooltip: 'Notu sil',
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () async {
                                  if (!await confirm(
                                    context,
                                    'Not silinsin mi?',
                                  )) {
                                    return;
                                  }
                                  if (!context.mounted) return;
                                  await runAction(
                                    context,
                                    () => ref
                                        .read(careRepositoryProvider)
                                        .deleteSessionNote(n.id),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
