import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/mood_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../journal/journal_edit_screen.dart';

class AnalysisResultScreen extends ConsumerStatefulWidget {
  const AnalysisResultScreen({super.key, required this.prediction});
  final EmotionPrediction prediction;

  @override
  ConsumerState<AnalysisResultScreen> createState() =>
      _AnalysisResultScreenState();
}

class _AnalysisResultScreenState extends ConsumerState<AnalysisResultScreen> {
  // Model emin değilse seçim kullanıcıya bırakılır.
  late String? _selected = widget.prediction.isConfident
      ? widget.prediction.top.key
      : null;

  @override
  Widget build(BuildContext context) {
    final p = widget.prediction;
    final top = ref.watch(emotionByIdProvider(p.top.key));
    final sorted = p.scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Scaffold(
      appBar: AppBar(title: const Text('Analiz sonucu')),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              p.isConfident ? top.emoji : '🤔',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 72),
            ),
            Text(
              p.isConfident
                  ? 'Tahmin: ${top.label}. Doğru mu?'
                  : 'Emin olamadım. Nasıl hissediyorsun?',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Bu bir tahmindir, teşhis değildir. En doğrusunu sen bilirsin.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            EmotionPicker(
              selected: _selected,
              onSelected: (id) => setState(() => _selected = id),
            ),
            const SizedBox(height: 24),
            Text(
              'Modelin en güçlü tahminleri',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            for (final s in sorted.take(3))
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(ref.watch(emotionByIdProvider(s.key)).label),
                trailing: Text('%${(s.value * 100).round()}'),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _selected == null
                  ? null
                  : () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => JournalEditScreen(
                          initialEmotion: _selected,
                          prediction: p,
                        ),
                      ),
                    ),
              child: const Text('Devam et'),
            ),
          ],
        ),
      ),
    );
  }
}
