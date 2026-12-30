import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/user_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

/// Danışman kendi profilini düzenler, danışan yalnızca okur.
class CounselorProfileScreen extends ConsumerWidget {
  const CounselorProfileScreen({
    super.key,
    required this.counselorId,
    required this.name,
  });

  final String counselorId;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOwner = ref.watch(uidProvider) == counselorId;
    final provider = counselorProfileProvider(counselorId);
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: PageBody(
        child: AsyncView(
          value: ref.watch(provider),
          isEmpty: (p) => p == null && !isOwner,
          emptyMessage: 'Danışman henüz profilini doldurmadı.',
          onRetry: () => ref.invalidate(provider),
          builder: (p) => isOwner
              ? _ProfileForm(id: counselorId, profile: p)
              : ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Text(
                      p!.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(p.specialty),
                    const SizedBox(height: 16),
                    Text(p.bio),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({required this.id, this.profile});
  final String id;
  final CounselorProfile? profile;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  late final _title = TextEditingController(text: widget.profile?.title);
  late final _specialty = TextEditingController(
    text: widget.profile?.specialty,
  );
  late final _bio = TextEditingController(text: widget.profile?.bio);

  @override
  void dispose() {
    _title.dispose();
    _specialty.dispose();
    _bio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      TextField(
        controller: _title,
        maxLength: 80,
        decoration: const InputDecoration(labelText: 'Unvan'),
      ),
      const SizedBox(height: 8),
      TextField(
        controller: _specialty,
        maxLength: 120,
        decoration: const InputDecoration(labelText: 'Uzmanlık alanı'),
      ),
      const SizedBox(height: 8),
      TextField(
        controller: _bio,
        maxLength: 1000,
        minLines: 4,
        maxLines: 8,
        decoration: const InputDecoration(
          labelText: 'Hakkımda',
          alignLabelWithHint: true,
        ),
      ),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: () => runAction(
          context,
          () => ref
              .read(careRepositoryProvider)
              .saveCounselorProfile(
                CounselorProfile(
                  id: widget.id,
                  title: _title.text.trim(),
                  specialty: _specialty.text.trim(),
                  bio: _bio.text.trim(),
                ),
              ),
          success: 'Profil kaydedildi.',
        ),
        child: const Text('Kaydet'),
      ),
    ],
  );
}
