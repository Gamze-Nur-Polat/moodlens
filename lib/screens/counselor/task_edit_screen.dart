import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/validators.dart';
import '../../models/care_models.dart';
import '../../models/user_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class TaskEditScreen extends ConsumerStatefulWidget {
  const TaskEditScreen({super.key, this.task, this.client});
  final CareTask? task;
  final ClientAssignment? client;

  @override
  ConsumerState<TaskEditScreen> createState() => _TaskEditScreenState();
}

class _TaskEditScreenState extends ConsumerState<TaskEditScreen> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.task?.title);
  late final _description = TextEditingController(
    text: widget.task?.description,
  );
  late String? _clientId = widget.task?.clientId ?? widget.client?.clientId;
  late String? _exerciseId = widget.task?.exerciseId;
  late DateTime _due =
      widget.task?.dueDate ?? DateTime.now().add(const Duration(days: 7));
  bool _busy = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save(List<ClientAssignment> clients) async {
    if (!_form.currentState!.validate()) return;
    final client = clients.where((c) => c.clientId == _clientId).firstOrNull;
    if (client == null) {
      showMessage(context, 'Bu danışan artık size atanmış değil.');
      return;
    }
    setState(() => _busy = true);
    final ok = await runAction(
      context,
      () => ref
          .read(careRepositoryProvider)
          .saveTask(
            existing: widget.task,
            client: client,
            title: _title.text,
            description: _description.text,
            dueDate: _due,
            exerciseId: _exerciseId,
          ),
      success: 'Görev kaydedildi.',
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Navigator.pop(context);
  }

  Future<void> _delete() async {
    if (!await confirm(context, 'Görev silinsin mi?') || !mounted) return;
    final ok = await runAction(
      context,
      () => ref.read(careRepositoryProvider).deleteTask(widget.task!.id),
      success: 'Görev silindi.',
    );
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final exercises = ref.watch(exercisesProvider).value ?? const <Exercise>[];
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? 'Görev ver' : 'Görevi düzenle'),
        actions: [
          if (widget.task != null)
            IconButton(
              tooltip: 'Sil',
              icon: const Icon(Icons.delete_outline),
              onPressed: _busy ? null : _delete,
            ),
        ],
      ),
      body: PageBody(
        child: AsyncView(
          value: ref.watch(clientsProvider),
          isEmpty: (c) => c.isEmpty,
          emptyMessage: 'Görev vermek için size danışan atanmalı.',
          onRetry: () => ref.invalidate(clientsProvider),
          builder: (clients) => Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                DropdownButtonFormField<String>(
                  initialValue: clients.any((c) => c.clientId == _clientId)
                      ? _clientId
                      : null,
                  decoration: const InputDecoration(labelText: 'Danışan'),
                  items: [
                    for (final c in clients)
                      DropdownMenuItem(
                        value: c.clientId,
                        child: Text(c.clientName),
                      ),
                  ],
                  onChanged: widget.task != null
                      ? null
                      : (v) => setState(() => _clientId = v),
                  validator: (v) => v == null ? 'Danışan seçin' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _title,
                  maxLength: 120,
                  decoration: const InputDecoration(labelText: 'Görev'),
                  validator: Validators.required,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _description,
                  maxLength: 2000,
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'Açıklama (isteğe bağlı)',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String?>(
                  key: ValueKey(exercises.length),
                  initialValue: exercises.any((e) => e.id == _exerciseId)
                      ? _exerciseId
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'Egzersiz (isteğe bağlı)',
                  ),
                  items: [
                    const DropdownMenuItem(child: Text('Yok')),
                    for (final e in exercises)
                      DropdownMenuItem(value: e.id, child: Text(e.title)),
                  ],
                  onChanged: (v) => _exerciseId = v,
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.event_outlined),
                  title: const Text('Son tarih'),
                  subtitle: Text(formatDateTime(_due)),
                  onTap: () async {
                    final picked = await pickDateTime(context, initial: _due);
                    if (picked != null && mounted) {
                      setState(() => _due = picked);
                    }
                  },
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _busy ? null : () => _save(clients),
                  child: Text(_busy ? 'Kaydediliyor…' : 'Kaydet'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
