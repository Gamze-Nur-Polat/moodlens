import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/mood_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final since = DateTime.now().subtract(Duration(days: _days));
    return Scaffold(
      appBar: AppBar(title: const Text('İstatistiklerim')),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 7, label: Text('7 gün')),
                ButtonSegment(value: 30, label: Text('30 gün')),
                ButtonSegment(value: 90, label: Text('90 gün')),
              ],
              selected: {_days},
              onSelectionChanged: (s) => setState(() => _days = s.first),
            ),
            const SizedBox(height: 16),
            AsyncView(
              value: ref
                  .watch(moodsProvider)
                  .whenData(
                    (all) =>
                        all.where((m) => m.createdAt.isAfter(since)).toList(),
                  ),
              isEmpty: (moods) => moods.isEmpty,
              emptyMessage: 'Bu dönemde kayıt yok.',
              onRetry: () => ref.invalidate(moodsProvider),
              builder: (moods) => MoodSummary(moods: moods),
            ),
          ],
        ),
      ),
    );
  }
}

class MoodSummary extends StatelessWidget {
  const MoodSummary({super.key, required this.moods});
  final List<MoodEntry> moods;

  @override
  Widget build(BuildContext context) {
    final average = moods.fold(0, (sum, m) => sum + m.intensity) / moods.length;
    final style = Theme.of(context).textTheme.titleMedium;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${moods.length} kayıt', style: style),
        Text(
          'Ortalama yoğunluk: ${average.toStringAsFixed(1).replaceAll('.', ',')} / 5',
        ),
        const SizedBox(height: 16),
        Text('Duygu dağılımı', style: style),
        const SizedBox(height: 8),
        EmotionBars(counts: countEmotions(moods)),
      ],
    );
  }
}
