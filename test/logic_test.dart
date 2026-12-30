import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:moodlens/core/formatters.dart';
import 'package:moodlens/core/permissions.dart';
import 'package:moodlens/core/validators.dart';
import 'package:moodlens/models/care_models.dart';
import 'package:moodlens/models/mood_models.dart';
import 'package:moodlens/models/user_models.dart';
import 'package:moodlens/services/face_preprocessor.dart';

MoodEntry mood(String emotion) => MoodEntry(
  id: '1',
  userId: 'u',
  emotionId: emotion,
  intensity: 3,
  source: 'manual',
  createdAt: DateTime(2026),
);

void main() {
  test('doğrulayıcılar hatalı girdiyi reddeder', () {
    expect(Validators.email('gecersiz'), isNotNull);
    expect(Validators.email('a@b.com'), isNull);
    expect(Validators.password('1234567'), isNotNull);
    expect(Validators.password('12345678'), isNull);
    expect(Validators.required('   '), isNotNull);
  });

  test('arama Türkçe büyük harfleri doğru küçültür', () {
    expect(normalizeForSearch('İYİ IŞIK'), 'iyi ışık');
  });

  test('gün anahtarı sıfır dolgulu üretilir', () {
    expect(dayKey(DateTime(2026, 1, 5)), '2026-01-05');
  });

  test('tahmin eşiğin altındaysa emin değildir', () {
    final low = EmotionPrediction({'happy': 0.4, 'sad': 0.35, 'fear': 0.25});
    final high = EmotionPrediction({'happy': 0.1, 'sad': 0.9});
    expect(low.top.key, 'happy');
    expect(low.isConfident, false);
    expect(high.top.key, 'sad');
    expect(high.isConfident, true);
  });

  test('duygu sayımı ve günlük birleştirme doğrudur', () {
    expect(countEmotions([mood('happy'), mood('happy'), mood('sad')]), {
      'happy': 2,
      'sad': 1,
    });
    expect(
      mergeDailyCounts(const [
        DailyStat(day: 'a', total: 2, counts: {'happy': 2}),
        DailyStat(day: 'b', total: 2, counts: {'happy': 1, 'sad': 1}),
      ]),
      {'happy': 3, 'sad': 1},
    );
  });

  test('rol yetkileri belgeden okunur, bilinmeyen durum güvenli kalır', () {
    final role = AppRole.fromMap('client', {
      'name': 'Danışan',
      'permissions': [Perm.moodsWrite],
    });
    expect(role.permissions.contains(Perm.moodsWrite), true);
    expect(role.permissions.contains(Perm.usersManage), false);
    expect(AppUser.fromMap('x', {}).isActive, false);
    expect(AppointmentStatus.parse('yok'), AppointmentStatus.requested);
  });

  test('yüz girdisi 48x48 ve 0-1 aralığındadır', () {
    // Sol yarısı siyah, sağ yarısı beyaz 96x96 görüntü.
    final rgba = Uint8List(96 * 96 * 4);
    for (var y = 0; y < 96; y++) {
      for (var x = 48; x < 96; x++) {
        final i = (y * 96 + x) * 4;
        rgba.fillRange(i, i + 4, 255);
      }
    }
    final out = prepareFace(
      rgba: rgba,
      width: 96,
      height: 96,
      left: 0,
      top: 0,
      faceWidth: 96,
      faceHeight: 96,
    );
    expect(out.length, 48 * 48);
    expect(out.first, 0.0);
    expect((out.last - 1).abs() < 1e-6, true);
  });

  test('görüntü sınırını aşan yüz kutusu hata vermez', () {
    final out = prepareFace(
      rgba: Uint8List(20 * 20 * 4),
      width: 20,
      height: 20,
      left: -5,
      top: 10,
      faceWidth: 30,
      faceHeight: 25,
    );
    expect(out.length, 48 * 48);
  });
}
