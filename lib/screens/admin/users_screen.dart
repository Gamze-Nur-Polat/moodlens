import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/permissions.dart';
import '../../models/user_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'user_detail_screen.dart';

class UsersScreen extends ConsumerStatefulWidget {
  const UsersScreen({super.key});

  @override
  ConsumerState<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends ConsumerState<UsersScreen> {
  String _query = '';
  String? _role;

  bool _matches(AppUser u) =>
      (_role == null || u.roleId == _role) &&
      normalizeForSearch('${u.displayName} ${u.email}')
          .contains(normalizeForSearch(_query.trim()));

  @override
  Widget build(BuildContext context) {
    final roles = ref.watch(rolesProvider).value ?? const <AppRole>[];
    String roleName(String id) =>
        roles.where((r) => r.id == id).firstOrNull?.name ?? id;
    return Scaffold(
      appBar: AppBar(title: const Text('Kullanıcılar')),
      body: PageBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'Ad veya e-posta ara',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final r in roles)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(r.name),
                        selected: _role == r.id,
                        onSelected: (on) =>
                            setState(() => _role = on ? r.id : null),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: AsyncView(
                value: ref
                    .watch(usersProvider)
                    .whenData((all) => all.where(_matches).toList()),
                isEmpty: (items) => items.isEmpty,
                emptyMessage: 'Kullanıcı bulunamadı.',
                onRetry: () => ref.invalidate(usersProvider),
                builder: (items) => ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, i) {
                    final u = items[i];
                    return ListTile(
                      leading: Icon(
                        u.roleId == RoleIds.admin
                            ? Icons.admin_panel_settings_outlined
                            : Icons.person_outline,
                      ),
                      title: Text(u.displayName),
                      subtitle: Text(
                        '${roleName(u.roleId)}${u.isActive ? '' : ' · Kapalı'}',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () =>
                          openScreen(context, UserDetailScreen(userId: u.id)),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
