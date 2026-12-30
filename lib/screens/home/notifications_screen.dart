import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Bildirimler')),
    body: PageBody(
      child: AsyncView(
        value: ref.watch(notificationsProvider),
        isEmpty: (items) => items.isEmpty,
        emptyMessage: 'Bildiriminiz yok.',
        onRetry: () => ref.invalidate(notificationsProvider),
        builder: (items) => ListView(
          children: [
            for (final n in items)
              ListTile(
                leading: Icon(
                  n.isRead
                      ? Icons.notifications_none
                      : Icons.notifications_active,
                ),
                title: Text(
                  n.title,
                  style: TextStyle(
                    fontWeight: n.isRead ? FontWeight.normal : FontWeight.bold,
                  ),
                ),
                subtitle: Text('${n.body}\n${formatDateTime(n.createdAt)}'),
                isThreeLine: true,
                onTap: n.isRead
                    ? null
                    : () => runAction(
                        context,
                        () => ref.read(careRepositoryProvider).markRead(n.id),
                      ),
                trailing: IconButton(
                  tooltip: 'Bildirimi sil',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => runAction(
                    context,
                    () => ref
                        .read(careRepositoryProvider)
                        .deleteNotification(n.id),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
