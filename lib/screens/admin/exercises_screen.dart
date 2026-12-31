import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/validators.dart';
import '../../models/care_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class ExercisesScreen extends ConsumerWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Egzersizler')),
    floatingActionButton: FloatingActionButton.extended(
      heroTag: null,
      onPressed: () => openScreen(context, const ExerciseEditScreen()),
      icon: const Icon(Icons.add),
      label: const Text('Egzersiz ekle'),
    ),
    body: PageBody(
      child: AsyncView(
        value: ref.watch(exercisesProvider),
        isEmpty: (items) => items.isEmpty,
        emptyMessage: 'Egzersiz yok.',
        onRetry: () => ref.invalidate(exercisesProvider),
        builder: (items) => ListView(
          padding: const EdgeInsets.only(bottom: 88),
          children: [
            for (final e in items)
              ListTile(
                leading: const Icon(Icons.self_improvement),
                title: Text(e.title),
                subtitle: Text('${e.minutes} dk'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    openScreen(context, ExerciseEditScreen(exercise: e)),
              ),
          ],
        ),
      ),
    ),
  );
}

class ExerciseEditScreen extends ConsumerStatefulWidget {
  const ExerciseEditScreen({super.key, this.exercise});
  final Exercise? exercise;

  @override
  ConsumerState<ExerciseEditScreen> createState() => _ExerciseEditScreenState();
}

class _ExerciseEditScreenState extends ConsumerState<ExerciseEditScreen> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.exercise?.title);
  late final _description = TextEditingController(
    text: widget.exercise?.description,
  );
  late final _minutes = TextEditingController(
    text: '${widget.exercise?.minutes ?? 5}',
  );

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _minutes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final ok = await runAction(
      context,
      () => ref
          .read(careRepositoryProvider)
          .saveExercise(
            id: widget.exercise?.id,
            title: _title.text,
            description: _description.text,
            minutes: int.parse(_minutes.text),
          ),
      success: 'Egzersiz kaydedildi.',
    );
    if (ok && mounted) Navigator.pop(context);
  }

  Future<void> _delete() async {
    if (!await confirm(context, 'Egzersiz silinsin mi?') || !mounted) return;
    final ok = await runAction(
      context,
      () =>
          ref.read(careRepositoryProvider).deleteExercise(widget.exercise!.id),
      success: 'Egzersiz silindi.',
    );
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        widget.exercise == null ? 'Egzersiz ekle' : 'Egzersizi düzenle',
      ),
      actions: [
        if (widget.exercise != null)
          IconButton(
            tooltip: 'Sil',
            icon: const Icon(Icons.delete_outline),
            onPressed: _delete,
          ),
      ],
    ),
    body: PageBody(
      child: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              maxLength: 120,
              decoration: const InputDecoration(labelText: 'Başlık'),
              validator: Validators.required,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _description,
              maxLength: 3000,
              minLines: 4,
              maxLines: 10,
              decoration: const InputDecoration(
                labelText: 'Açıklama',
                alignLabelWithHint: true,
              ),
              validator: Validators.required,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _minutes,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Süre (dakika)'),
              validator: (v) {
                final n = int.tryParse(v ?? '');
                return n == null || n < 1 || n > 120
                    ? '1 ile 120 arasında bir sayı girin'
                    : null;
              },
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _save, child: const Text('Kaydet')),
          ],
        ),
      ),
    ),
  );
}
