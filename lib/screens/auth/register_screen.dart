import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/validators.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'consent_text.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _accepted = false;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_form.currentState!.validate()) return;
    if (!_accepted) {
      showMessage(context, 'Devam etmek için onay vermelisiniz.');
      return;
    }
    setState(() => _busy = true);
    final ok = await runAction(
      context,
      () => ref
          .read(authRepositoryProvider)
          .register(
            name: _name.text,
            email: _email.text,
            password: _password.text,
          ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Hesap oluştur')),
    body: PageBody(
      child: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Ad soyad'),
              textCapitalization: TextCapitalization.words,
              maxLength: 80,
              validator: Validators.required,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'E-posta'),
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _password,
              decoration: const InputDecoration(
                labelText: 'Şifre',
                helperText: 'En az 8 karakter',
              ),
              obscureText: true,
              validator: Validators.password,
            ),
            const SizedBox(height: 16),
            const ConsentText(),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _accepted,
              onChanged: (v) => setState(() => _accepted = v ?? false),
              title: const Text('Okudum, verilerimin kullanımını onaylıyorum.'),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _busy ? null : _register,
              child: Text(_busy ? 'Hesap açılıyor…' : 'Hesap oluştur'),
            ),
          ],
        ),
      ),
    ),
  );
}
