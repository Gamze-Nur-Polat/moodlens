import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'consent_text.dart';

/// Hesap açılıp profil belgesi yazılamadıysa (ör. bağlantı koptuysa) görünür.
class CompleteProfileScreen extends ConsumerWidget {
  const CompleteProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider).value;
    final fallback = auth?.email?.split('@').first ?? 'Kullanıcı';
    return Scaffold(
      appBar: AppBar(title: const Text('Kaydı tamamla')),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text('Hesabınız açıldı, profilinizi oluşturmamız gerekiyor.'),
            const SizedBox(height: 16),
            const ConsentText(),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => runAction(
                context,
                () => ref
                    .read(authRepositoryProvider)
                    .createProfile(auth?.displayName ?? fallback),
              ),
              child: const Text('Onaylıyorum ve tamamla'),
            ),
            TextButton(
              onPressed: () => ref.read(authRepositoryProvider).signOut(),
              child: const Text('Çıkış yap'),
            ),
          ],
        ),
      ),
    );
  }
}
