import 'package:firebase_core/firebase_core.dart';

/// Kullanıcıya gösterilebilecek, anlamı belli uygulama hatası.
class AppException implements Exception {
  const AppException(this.message);
  final String message;
  @override
  String toString() => message;
}

String friendlyError(Object error) {
  if (error is AppException) return error.message;
  if (error is FirebaseException) {
    return switch (error.code) {
      'permission-denied' => 'Bu işlem için yetkiniz yok.',
      'unavailable' ||
      'network-request-failed' => 'İnternet bağlantısı kurulamadı.',
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' => 'E-posta veya şifre hatalı.',
      'email-already-in-use' => 'Bu e-posta adresi zaten kayıtlı.',
      'weak-password' => 'Şifre yeterince güçlü değil.',
      'invalid-email' => 'E-posta adresi geçersiz.',
      'too-many-requests' =>
        'Çok fazla deneme yapıldı. Biraz bekleyip tekrar deneyin.',
      'operation-not-allowed' =>
        'E-posta ile giriş Firebase konsolunda açık değil.',
      _ => 'İşlem tamamlanamadı (${error.code}).',
    };
  }
  return 'Beklenmeyen bir hata oluştu.';
}
