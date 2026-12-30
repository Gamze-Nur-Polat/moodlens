import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/permissions.dart';
import '../../core/validators.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../auth/consent_text.dart';
import '../counselor/counselor_profile_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(
    BuildContext context,
    WidgetRef ref,
    String uid,
    String current,
  ) async {
    final controller = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Adını düzenle'),
        content: TextField(
          controller: controller,
          maxLength: 80,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
    if (name == null || !context.mounted) return;
    if (Validators.required(name) != null) {
      showMessage(context, 'Ad boş bırakılamaz.');
      return;
    }
    await runAction(
      context,
      () => ref.read(authRepositoryProvider).updateName(uid, name),
      success: 'Adınız güncellendi.',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).value;
    final role = ref.watch(currentRoleProvider).value;
    final perms = ref.watch(permissionsProvider);
    final assignment = ref.watch(myAssignmentProvider).value;
    if (user == null) return const SizedBox.shrink();
    return Scaffold(
      appBar: AppBar(title: const Text('Profil ve ayarlar')),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(user.displayName),
              subtitle: Text('${user.email}\n${role?.name ?? user.roleId}'),
              isThreeLine: true,
              trailing: IconButton(
                tooltip: 'Adı düzenle',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () =>
                    _editName(context, ref, user.id, user.displayName),
              ),
            ),
            if (perms.contains(Perm.moodsWrite))
              ListTile(
                leading: const Icon(Icons.support_agent),
                title: const Text('Danışmanım'),
                subtitle: Text(assignment?.counselorName ?? 'Henüz atanmadı'),
                trailing: assignment == null
                    ? null
                    : const Icon(Icons.chevron_right),
                onTap: assignment == null
                    ? null
                    : () => openScreen(
                        context,
                        CounselorProfileScreen(
                          counselorId: assignment.counselorId,
                          name: assignment.counselorName,
                        ),
                      ),
              ),
            if (perms.contains(Perm.clientsRead))
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: const Text('Danışman profilim'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => openScreen(
                  context,
                  CounselorProfileScreen(
                    counselorId: user.id,
                    name: user.displayName,
                  ),
                ),
              ),
            ListTile(
              leading: const Icon(Icons.lock_reset),
              title: const Text('Şifre yenileme e-postası gönder'),
              onTap: () => runAction(
                context,
                () => ref
                    .read(authRepositoryProvider)
                    .sendPasswordReset(user.email),
                success: 'E-posta gönderildi.',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Veri kullanımı'),
              onTap: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: ConsentText(),
                  ),
                ),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Çıkış yap'),
              onTap: () => ref.read(authRepositoryProvider).signOut(),
            ),
          ],
        ),
      ),
    );
  }
}
