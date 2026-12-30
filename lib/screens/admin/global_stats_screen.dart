import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/mood_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class GlobalStatsScreen extends ConsumerWidget {
  const GlobalStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Genel istatistikler')),
    body: PageBody(
      child: AsyncView(
        value: ref.watch(dailyStatsProvider),
        isEmpty: (days) => days.isEmpty,
        emptyMessage: 'Henüz istatistik yok.',
        onRetry: () => ref.invalidate(dailyStatsProvider),
        builder: (days) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Son 30 günün toplamı. Kişi bilgisi içermez; sonradan silinen veya düzeltilen kayıtlar sayaçtan düşülmez.',
            ),
            const SizedBox(height: 16),
            Text(
              'Toplam ${days.fold(0, (sum, d) => sum + d.total)} kayıt',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            EmotionBars(counts: mergeDailyCounts(days)),
            const Divider(height: 32),
            for (final d in days.reversed)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(d.day),
                trailing: Text('${d.total} kayıt'),
              ),
          ],
        ),
      ),
    ),
  );
}
