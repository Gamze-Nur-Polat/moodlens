import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/permissions.dart';
import '../../models/care_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../counselor/task_edit_screen.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  bool _showDone = false;

  void _showDetail(CareTask task) {
    final exercise = ref
        .read(exercisesProvider)
        .value
        ?.where((e) => e.id == task.exerciseId)
        .firstOrNull;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(task.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                task.description.isEmpty ? 'Açıklama yok.' : task.description,
              ),
              if (exercise != null) ...[
                const Divider(height: 32),
                Text(
                  '${exercise.title} · ${exercise.minutes} dk',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(exercise.description),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final asCounselor = ref
        .watch(permissionsProvider)
        .contains(Perm.tasksManage);
    final tasks = ref.watch(tasksProvider(asCounselor));
    ref.watch(exercisesProvider); // Ayrıntı penceresi için hazır tutulur.
    return Scaffold(
      appBar: AppBar(title: const Text('Görevler')),
      floatingActionButton: asCounselor
          ? FloatingActionButton.extended(
              heroTag: null,
              onPressed: () => openScreen(context, const TaskEditScreen()),
              icon: const Icon(Icons.add),
              label: const Text('Görev ver'),
            )
          : null,
      body: PageBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Açık')),
                  ButtonSegment(value: true, label: Text('Tamamlanan')),
                ],
                selected: {_showDone},
                onSelectionChanged: (s) => setState(() => _showDone = s.first),
              ),
            ),
            Expanded(
              child: AsyncView(
                value: tasks.whenData(
                  (all) => all.where((t) => t.isDone == _showDone).toList(),
                ),
                isEmpty: (items) => items.isEmpty,
                emptyMessage: _showDone
                    ? 'Tamamlanan görev yok.'
                    : 'Açık görev yok.',
                onRetry: () => ref.invalidate(tasksProvider(asCounselor)),
                builder: (items) => ListView(
                  padding: const EdgeInsets.only(bottom: 88),
                  children: [
                    for (final t in items)
                      ListTile(
                        leading: asCounselor
                            ? Icon(
                                t.isDone
                                    ? Icons.check_circle_outline
                                    : Icons.radio_button_unchecked,
                              )
                            : Checkbox(
                                value: t.isDone,
                                onChanged: (v) => runAction(
                                  context,
                                  () => ref
                                      .read(careRepositoryProvider)
                                      .setTaskDone(t, v ?? false),
                                ),
                              ),
                        title: Text(t.title),
                        subtitle: Text(
                          '${asCounselor ? '${t.clientName} · ' : ''}Son tarih: ${formatDate(t.dueDate)}',
                        ),
                        onTap: () => asCounselor
                            ? openScreen(context, TaskEditScreen(task: t))
                            : _showDetail(t),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
