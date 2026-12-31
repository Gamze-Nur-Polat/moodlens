import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../core/permissions.dart';
import '../../models/care_models.dart';
import '../../models/user_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

class AppointmentsScreen extends ConsumerWidget {
  const AppointmentsScreen({super.key});

  Future<void> _create(
    BuildContext context,
    WidgetRef ref,
    bool asCounselor,
  ) async {
    ClientAssignment? client;
    if (asCounselor) {
      client = await showModalBottomSheet<ClientAssignment>(
        context: context,
        showDragHandle: true,
        builder: (_) => const _ClientSheet(),
      );
    } else {
      client = ref.read(myAssignmentProvider).value;
      if (client == null) {
        showMessage(context, 'Randevu için önce danışman atanmalı.');
      }
    }
    if (client == null || !context.mounted) return;
    final selected = client;
    final startsAt = await pickDateTime(context);
    if (startsAt == null || !context.mounted) return;
    if (startsAt.isBefore(DateTime.now())) {
      showMessage(context, 'Geçmiş bir saat seçilemez.');
      return;
    }
    await runAction(
      context,
      () => ref
          .read(careRepositoryProvider)
          .createAppointment(
            client: selected,
            startsAt: startsAt,
            note: '',
            asCounselor: asCounselor,
          ),
      success: asCounselor ? 'Randevu oluşturuldu.' : 'İstek gönderildi.',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asCounselor = ref
        .watch(permissionsProvider)
        .contains(Perm.appointmentsManage);
    ref.watch(myAssignmentProvider);
    final uid = ref.watch(uidProvider) ?? '';

    void setStatus(Appointment a, AppointmentStatus s) => runAction(
      context,
      () => ref
          .read(careRepositoryProvider)
          .setAppointmentStatus(a, s, actorId: uid),
      success: 'Randevu güncellendi.',
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Randevular')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () => _create(context, ref, asCounselor),
        icon: const Icon(Icons.add),
        label: Text(asCounselor ? 'Randevu oluştur' : 'Randevu iste'),
      ),
      body: PageBody(
        child: AsyncView(
          value: ref.watch(appointmentsProvider(asCounselor)),
          isEmpty: (items) => items.isEmpty,
          emptyMessage: 'Randevunuz yok.',
          onRetry: () => ref.invalidate(appointmentsProvider(asCounselor)),
          builder: (items) => ListView(
            padding: const EdgeInsets.only(bottom: 88),
            children: [
              for (final a in items)
                ListTile(
                  leading: const Icon(Icons.event_outlined),
                  title: Text(formatDateTime(a.startsAt)),
                  subtitle: Text(
                    '${asCounselor ? a.clientName : a.counselorName} · ${a.status.label}',
                  ),
                  trailing: !a.isOpen
                      ? null
                      : PopupMenuButton<AppointmentStatus>(
                          tooltip: 'Durumu değiştir',
                          onSelected: (s) => setStatus(a, s),
                          itemBuilder: (_) => [
                            if (asCounselor &&
                                a.status == AppointmentStatus.requested)
                              const PopupMenuItem(
                                value: AppointmentStatus.planned,
                                child: Text('İsteği onayla'),
                              ),
                            if (asCounselor &&
                                a.status == AppointmentStatus.planned)
                              const PopupMenuItem(
                                value: AppointmentStatus.done,
                                child: Text('Tamamlandı'),
                              ),
                            const PopupMenuItem(
                              value: AppointmentStatus.cancelled,
                              child: Text('İptal et'),
                            ),
                          ],
                        ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ClientSheet extends ConsumerWidget {
  const _ClientSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) => SafeArea(
    child: AsyncView(
      value: ref.watch(clientsProvider),
      isEmpty: (items) => items.isEmpty,
      emptyMessage: 'Size atanmış danışan yok.',
      builder: (items) => ListView(
        shrinkWrap: true,
        children: [
          for (final c in items)
            ListTile(
              title: Text(c.clientName),
              onTap: () => Navigator.pop(context, c),
            ),
        ],
      ),
    ),
  );
}
