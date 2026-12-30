import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/validators.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'register_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    await runAction(
      context,
      () =>
          ref.read(authRepositoryProvider).signIn(_email.text, _password.text),
    );
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _resetPassword() async {
    final error = Validators.email(_email.text);
    if (error != null) {
      showMessage(context, 'Önce e-posta adresinizi yazın.');
      return;
    }
    await runAction(
      context,
      () => ref.read(authRepositoryProvider).sendPasswordReset(_email.text),
      success: 'Bu adres kayıtlıysa şifre yenileme bağlantısı gönderildi.',
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: PageBody(
      child: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 48),
            Text('MoodLens', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            const Text('Duygularını fark et, kaydet ve istersen paylaş.'),
            const SizedBox(height: 32),
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'E-posta'),
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              validator: Validators.email,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _password,
              decoration: const InputDecoration(labelText: 'Şifre'),
              obscureText: true,
              autofillHints: const [AutofillHints.password],
              validator: Validators.required,
              onFieldSubmitted: (_) => _signIn(),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _busy ? null : _resetPassword,
                child: const Text('Şifremi unuttum'),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _busy ? null : _signIn,
              child: Text(_busy ? 'Giriş yapılıyor…' : 'Giriş yap'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _busy
                  ? null
                  : () => openScreen(context, const RegisterScreen()),
              child: const Text('Hesap oluştur'),
            ),
          ],
        ),
      ),
    ),
  );
}
