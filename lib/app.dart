import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme.dart';
import 'providers/providers.dart';
import 'screens/auth/complete_profile_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_shell.dart';
import 'widgets/common.dart';

class MoodLensApp extends StatelessWidget {
  const MoodLensApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'MoodLens',
    debugShowCheckedModeBanner: false,
    theme: buildTheme(Brightness.light),
    darkTheme: buildTheme(Brightness.dark),
    locale: const Locale('tr'),
    supportedLocales: const [Locale('tr')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: const AuthGate(),
  );
}

/// Oturum ve hesap durumuna göre doğru ekranı açar.
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider);
    final user = ref.watch(currentUserProvider);
    if (auth.isLoading) return const Scaffold(body: _Loading());
    if (auth.value == null) return const LoginScreen();
    if (user.isLoading) return const Scaffold(body: _Loading());
    if (user.hasError) {
      return Scaffold(
        body: AsyncView(
          value: user,
          builder: (_) => const SizedBox.shrink(),
          onRetry: () => ref.invalidate(currentUserProvider),
        ),
      );
    }
    final data = user.value;
    if (data == null) return const CompleteProfileScreen();
    if (!data.isActive) {
      return Scaffold(
        body: MessageView(
          icon: Icons.lock_outline,
          message: 'Hesabınız kapatılmış. Yöneticiyle iletişime geçin.',
          actionLabel: 'Çıkış yap',
          onAction: () => ref.read(authRepositoryProvider).signOut(),
        ),
      );
    }
    return HomeShell(key: ValueKey('${data.id}-${data.roleId}'));
  }
}

class _Loading extends StatelessWidget {
  const _Loading();
  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}
