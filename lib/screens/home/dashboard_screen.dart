import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/permissions.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../admin/audit_log_screen.dart';
import '../admin/roles_screen.dart';
import '../analysis/camera_analysis_screen.dart';
import '../journal/journal_edit_screen.dart';
import '../journal/stats_screen.dart';
import 'notifications_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).value;
    final role = ref.watch(currentRoleProvider);
    final perms = ref.watch(permissionsProvider);
    final unread =
        ref
            .watch(notificationsProvider)
            .value
            ?.where((n) => !n.isRead)
            .length ??
        0;
    final asCounselor = perms.contains(Perm.appointmentsManage);
    final hasCare = asCounselor || perms.contains(Perm.appointmentsRequest);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MoodLens'),
        actions: [
          IconButton(
            tooltip: 'Bildirimler',
            onPressed: () => openScreen(context, const NotificationsScreen()),
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text('$unread'),
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Merhaba, ${user?.displayName ?? ''}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(role.value?.name ?? ''),
            const SizedBox(height: 16),
            if (role.hasValue && role.value == null)
              _SetupCard(isAdmin: user?.roleId == RoleIds.admin),
            if (perms.contains(Perm.moodsWrite)) ...[
              FilledButton.icon(
                onPressed: () =>
                    openScreen(context, const CameraAnalysisScreen()),
                icon: const Icon(Icons.face_outlined),
                label: const Text('Duygumu analiz et'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => openScreen(context, const JournalEditScreen()),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Elle kayıt ekle'),
              ),
              const SizedBox(height: 16),
              const _RecentMoods(),
            ],
            if (hasCare) _CareSummary(asCounselor: asCounselor),
            if (perms.contains(Perm.rolesManage))
              Card(
                child: ListTile(
                  leading: const Icon(Icons.admin_panel_settings_outlined),
                  title: const Text('Roller ve yetkiler'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => openScreen(context, const RolesScreen()),
                ),
              ),
            if (perms.contains(Perm.auditRead))
              Card(
                child: ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('İşlem kayıtları'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => openScreen(context, const AuditLogScreen()),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SetupCard extends ConsumerWidget {
  const _SetupCard({required this.isAdmin});
  final bool isAdmin;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAdmin
                ? 'Roller, duygu türleri ve egzersizler henüz yüklenmemiş.'
                : 'Sistem kurulumu tamamlanmadı. Yöneticinin başlangıç verilerini yüklemesi gerekiyor.',
          ),
          if (isAdmin) ...[
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => runAction(
                context,
                ref.read(adminRepositoryProvider).seedInitialData,
                success: 'Başlangıç verileri yüklendi.',
              ),
              child: const Text('Başlangıç verilerini yükle'),
            ),
          ],
        ],
      ),
    ),
  );
}

class _RecentMoods extends ConsumerWidget {
  const _RecentMoods();

  @override
  Widget build(BuildContext context, WidgetRef ref) => Card(
    child: Column(
      children: [
        ListTile(
          title: const Text('Son duygular'),
          trailing: TextButton(
            onPressed: () => openScreen(context, const StatsScreen()),
            child: const Text('İstatistikler'),
          ),
        ),
        AsyncView(
          value: ref.watch(moodsProvider),
          isEmpty: (moods) => moods.isEmpty,
          emptyMessage: 'İlk kaydını ekleyince burada görünecek.',
          onRetry: () => ref.invalidate(moodsProvider),
          builder: (moods) => Column(
            children: [
              for (final m in moods.take(3))
                Builder(
                  builder: (context) {
                    final e = ref.watch(emotionByIdProvider(m.emotionId));
                    return ListTile(
                      dense: true,
                      leading: Text(
                        e.emoji,
                        style: const TextStyle(fontSize: 24),
                      ),
                      title: Text(e.label),
                      subtitle: Text(formatDateTime(m.createdAt)),
                    );
                  },
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _CareSummary extends ConsumerWidget {
  const _CareSummary({required this.asCounselor});
  final bool asCounselor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final next = (ref.watch(appointmentsProvider(asCounselor)).value ?? [])
        .where((a) => a.isOpen && a.startsAt.isAfter(now))
        .lastOrNull; // Liste yeniden eskiye sıralı; sonuncu en yakındır.
    final open = (ref.watch(tasksProvider(asCounselor)).value ?? [])
        .where((t) => !t.isDone)
        .length;
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.event_outlined),
            title: const Text('Sıradaki randevu'),
            subtitle: Text(
              next == null
                  ? 'Yaklaşan randevu yok'
                  : '${formatDateTime(next.startsAt)} · ${next.status.label}',
            ),
          ),
          ListTile(
            leading: const Icon(Icons.task_alt),
            title: const Text('Açık görevler'),
            trailing: Text('$open'),
          ),
        ],
      ),
    );
  }
}
