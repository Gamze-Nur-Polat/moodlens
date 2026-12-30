import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/mood_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class JournalEditScreen extends ConsumerStatefulWidget {
  const JournalEditScreen({
    super.key,
    this.entry,
    this.initialEmotion,
    this.prediction,
  });

  final JournalEntry? entry;
  final String? initialEmotion;
  final EmotionPrediction? prediction;

  @override
  ConsumerState<JournalEditScreen> createState() => _JournalEditScreenState();
}

class _JournalEditScreenState extends ConsumerState<JournalEditScreen> {
  late final _title = TextEditingController(text: widget.entry?.title);
  late final _content = TextEditingController(text: widget.entry?.content);
  late String? _emotion = widget.entry?.emotionId ?? widget.initialEmotion;
  late int _intensity = widget.entry?.intensity ?? 3;
  late bool _share = widget.entry?.isShared ?? false;
  bool _busy = false;

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  Future<void> _save(String? counselorId) async {
    final emotion = _emotion;
    final uid = ref.read(uidProvider);
    if (uid == null) return;
    if (emotion == null) {
      showMessage(context, 'Bir duygu seçin.');
      return;
    }
    setState(() => _busy = true);
    final repo = ref.read(moodRepositoryProvider);
    final shareWith = _share ? counselorId : null;
    final entry = widget.entry;
    final ok = await runAction(
      context,
      () => entry == null
          ? repo.createEntry(
              uid: uid,
              emotionId: emotion,
              intensity: _intensity,
              title: _title.text,
              content: _content.text,
              shareWith: shareWith,
              prediction: widget.prediction,
            )
          : repo.updateEntry(
              entry,
              emotionId: emotion,
              intensity: _intensity,
              title: _title.text,
              content: _content.text,
              shareWith: shareWith,
            ),
      success: 'Kaydedildi.',
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final assignment = ref.watch(myAssignmentProvider).value;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.entry == null ? 'Yeni kayıt' : 'Kaydı düzenle'),
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Nasıl hissediyorsun?',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            EmotionPicker(
              selected: _emotion,
              onSelected: (id) => setState(() => _emotion = id),
            ),
            const SizedBox(height: 16),
            Text('Yoğunluk: $_intensity / 5'),
            Slider(
              value: _intensity.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              label: '$_intensity',
              onChanged: (v) => setState(() => _intensity = v.round()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _title,
              maxLength: 120,
              decoration: const InputDecoration(
                labelText: 'Başlık (isteğe bağlı)',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _content,
              maxLength: 5000,
              minLines: 5,
              maxLines: 12,
              decoration: const InputDecoration(
                labelText: 'Neler oldu? (isteğe bağlı)',
                alignLabelWithHint: true,
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Danışmanımla paylaş'),
              subtitle: Text(
                assignment == null
                    ? 'Henüz danışmanın yok'
                    : '${assignment.counselorName} bu kaydı görebilir',
              ),
              value: _share && assignment != null,
              onChanged: assignment == null
                  ? null
                  : (v) => setState(() => _share = v),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _busy ? null : () => _save(assignment?.counselorId),
              child: Text(_busy ? 'Kaydediliyor…' : 'Kaydet'),
            ),
          ],
        ),
      ),
    );
  }
}
