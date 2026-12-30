import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/permissions.dart';
import '../../models/user_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class UserDetailScreen extends ConsumerWidget {
  const UserDetailScreen({super.key, required this.userId});
  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Kullanıcı ayrıntısı')),
    body: PageBody(
      child: AsyncView(
        value: ref.watch(usersProvider),
        isEmpty: (users) => !users.any((u) => u.id == userId),
        emptyMessage: 'Kullanıcı bulunamadı.',
        onRetry: () => ref.invalidate(usersProvider),
        builder: (users) => _Detail(
          user: users.firstWhere((u) => u.id == userId),
          counselors: [
            for (final u in users)
              if (u.roleId == RoleIds.counselor && u.isActive) u,
          ],
        ),
      ),
    ),
  );
}

class _Detail extends ConsumerWidget {
  const _Detail({required this.user, required this.counselors});
  final AppUser user;
  final List<AppUser> counselors;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(uidProvider) ?? '';
    final isSelf = me == user.id;
    final roles = ref.watch(rolesProvider).value ?? const <AppRole>[];
    final assignment = ref
        .watch(assignmentsProvider)
        .value
        ?.where((a) => a.clientId == user.id)
        .firstOrNull;
    final repo = ref.read(adminRepositoryProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          user.displayName,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        Text(user.email),
        Text('Kayıt: ${formatDate(user.createdAt)}'),
        const SizedBox(height: 24),
        if (isSelf)
          const Text('Kendi rolünüzü ve hesap durumunuzu değiştiremezsiniz.'),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          key: ValueKey('role-${user.roleId}-${roles.length}'),
          initialValue: roles.any((r) => r.id == user.roleId)
              ? user.roleId
              : null,
          decoration: const InputDecoration(labelText: 'Rol'),
          items: [
            for (final r in roles)
              DropdownMenuItem(value: r.id, child: Text(r.name)),
          ],
          onChanged: isSelf
              ? null
              : (v) {
                  if (v == null || v == user.roleId) return;
                  runAction(
                    context,
                    () => repo.setRole(me, user, v),
                    success: 'Rol güncellendi.',
                  );
                },
        ),
        if (user.roleId == RoleIds.client) ...[
          const SizedBox(height: 16),
          DropdownButtonFormField<String?>(
            key: ValueKey(
              'counselor-${assignment?.counselorId}-${counselors.length}',
            ),
            initialValue: counselors.any((c) => c.id == assignment?.counselorId)
                ? assignment?.counselorId
                : null,
            decoration: const InputDecoration(labelText: 'Danışmanı'),
            items: [
              const DropdownMenuItem(child: Text('Atanmadı')),
              for (final c in counselors)
                DropdownMenuItem(value: c.id, child: Text(c.displayName)),
            ],
            onChanged: (id) {
              if (id == assignment?.counselorId) return;
              runAction(
                context,
                () => repo.assignCounselor(
                  me,
                  user,
                  counselors.where((c) => c.id == id).firstOrNull,
                ),
                success: 'Atama güncellendi.',
              );
            },
          ),
        ],
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Hesap açık'),
          value: user.isActive,
          onChanged: isSelf
              ? null
              : (v) => runAction(
                  context,
                  () => repo.setActive(me, user, v),
                  success: v ? 'Hesap açıldı.' : 'Hesap kapatıldı.',
                ),
        ),
      ],
    );
  }
}
