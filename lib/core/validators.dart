abstract final class Validators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Bu alan zorunludur' : null;

  static String? email(String? v) =>
      _email.hasMatch((v ?? '').trim()) ? null : 'Geçerli bir e-posta girin';

  static String? password(String? v) =>
      (v ?? '').length >= 8 ? null : 'Şifre en az 8 karakter olmalı';
}
