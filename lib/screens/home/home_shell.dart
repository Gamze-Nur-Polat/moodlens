import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/permissions.dart';
import '../../providers/providers.dart';
import '../admin/exercises_screen.dart';
import '../admin/global_stats_screen.dart';
import '../admin/users_screen.dart';
import '../counselor/client_list_screen.dart';
import '../journal/journal_list_screen.dart';
import 'appointments_screen.dart';
import 'dashboard_screen.dart';
import 'profile_screen.dart';
import 'tasks_screen.dart';

/// Alt menüyü kullanıcının yetkilerine göre kurar.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _index = 0;

  /// Açılmış sekmeler bellekte tutulur, geri dönünce yeniden yüklenmez.
  final _visited = <String>{};

  @override
  Widget build(BuildContext context) {
    final perms = ref.watch(permissionsProvider);
    bool any(List<String> p) => p.any(perms.contains);

    if (perms.contains(Perm.moodsWrite)) {
      // Danışman değiştiyse eski paylaşımları kapat.
      ref.listen(myAssignmentProvider, (previous, next) {
        if (previous == null || !previous.hasValue || !next.hasValue) return;
        final before = previous.value?.counselorId;
        final after = next.value?.counselorId;
        final uid = ref.read(uidProvider);
        if (before != after && uid != null) {
          ref
              .read(moodRepositoryProvider)
              .revokeStaleShares(uid, after)
              .ignore();
        }
      });
    }

    final tabs = <(IconData, String, Widget)>[
      (Icons.home_outlined, 'Ana sayfa', const DashboardScreen()),
      if (perms.contains(Perm.moodsWrite))
        (Icons.book_outlined, 'Günlük', const JournalListScreen()),
      if (perms.contains(Perm.clientsRead))
        (Icons.people_outline, 'Danışanlar', const ClientListScreen()),
      if (any([Perm.tasksComplete, Perm.tasksManage]))
        (Icons.task_alt, 'Görevler', const TasksScreen()),
      if (any([Perm.appointmentsRequest, Perm.appointmentsManage]))
        (Icons.event_outlined, 'Randevular', const AppointmentsScreen()),
      if (perms.contains(Perm.usersManage))
        (Icons.manage_accounts_outlined, 'Kullanıcılar', const UsersScreen()),
      if (perms.contains(Perm.exercisesManage))
        (Icons.self_improvement, 'Egzersizler', const ExercisesScreen()),
      if (perms.contains(Perm.globalStatsRead))
        (Icons.bar_chart, 'İstatistik', const GlobalStatsScreen()),
      (Icons.person_outline, 'Profil', const ProfileScreen()),
    ];
    final index = _index.clamp(0, tabs.length - 1);
    _visited.add(tabs[index].$2);

    return Scaffold(
      body: IndexedStack(
        index: index,
        children: [
          for (final t in tabs)
            KeyedSubtree(
              key: ValueKey(t.$2),
              child: _visited.contains(t.$2) ? t.$3 : const SizedBox.shrink(),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          for (final t in tabs)
            NavigationDestination(icon: Icon(t.$1), label: t.$2),
        ],
      ),
    );
  }
}
