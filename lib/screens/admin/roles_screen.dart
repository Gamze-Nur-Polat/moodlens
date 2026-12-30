import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/permissions.dart';
import '../../models/user_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class RolesScreen extends ConsumerWidget {
  const RolesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Roller ve yetkiler')),
    body: PageBody(
      child: AsyncView(
        value: ref.watch(rolesProvider),
        isEmpty: (roles) => roles.isEmpty,
        emptyMessage: 'Rol tanımlı değil.',
        onRetry: () => ref.invalidate(rolesProvider),
        builder: (roles) =>
            ListView(children: [for (final r in roles) _RoleTile(role: r)]),
      ),
    ),
  );
}

class _RoleTile extends ConsumerWidget {
  const _RoleTile({required this.role});
  final AppRole role;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Yöneticinin kendini kilitlememesi için admin rolü sabittir.
    final locked = role.id == RoleIds.admin;
    return ExpansionTile(
      title: Text(role.name),
      subtitle: Text(
        locked
            ? 'Admin rolü değiştirilemez'
            : '${role.permissions.length} yetki',
      ),
      children: [
        for (final p in Perm.labels.entries)
          CheckboxListTile(
            title: Text(p.value),
            value: role.permissions.contains(p.key),
            onChanged: locked
                ? null
                : (on) => runAction(
                    context,
                    () => ref
                        .read(adminRepositoryProvider)
                        .setPermissions(
                          ref.read(uidProvider) ?? '',
                          role,
                          on ?? false
                              ? {...role.permissions, p.key}
                              : ({...role.permissions}..remove(p.key)),
                        ),
                  ),
          ),
      ],
    );
  }
}
