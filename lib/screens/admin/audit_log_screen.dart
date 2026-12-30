import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class AuditLogScreen extends ConsumerWidget {
  const AuditLogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(usersProvider).value ?? const [];
    String nameOf(String id) =>
        users.where((u) => u.id == id).firstOrNull?.displayName ?? id;
    return Scaffold(
      appBar: AppBar(title: const Text('İşlem kayıtları')),
      body: PageBody(
        child: AsyncView(
          value: ref.watch(auditLogsProvider),
          isEmpty: (items) => items.isEmpty,
          onRetry: () => ref.invalidate(auditLogsProvider),
          builder: (items) => ListView(
            children: [
              for (final log in items)
                ListTile(
                  leading: const Icon(Icons.history),
                  title: Text(log.action),
                  subtitle: Text(
                    '${nameOf(log.targetId)} · ${formatDateTime(log.createdAt)}',
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
