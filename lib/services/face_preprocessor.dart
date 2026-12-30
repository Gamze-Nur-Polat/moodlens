import 'dart:math' as math;
import 'dart:typed_data';

const faceInputSize = 48;

/// RGBA görüntüden yüz bölgesini kırpar, griye çevirir ve modelin beklediği
/// 48x48, [0, 1] aralığındaki girdiye dönüştürür.
Float32List prepareFace({
  required Uint8List rgba,
  required int width,
  required int height,
  required int left,
  required int top,
  required int faceWidth,
  required int faceHeight,
}) {
  final side = math.max(faceWidth, faceHeight);
  final x0 = left + (faceWidth - side) ~/ 2;
  final y0 = top + (faceHeight - side) ~/ 2;

  double grayAt(int x, int y) {
    final i = (y.clamp(0, height - 1) * width + x.clamp(0, width - 1)) * 4;
    return 0.299 * rgba[i] + 0.587 * rgba[i + 1] + 0.114 * rgba[i + 2];
  }

  final out = Float32List(faceInputSize * faceInputSize);
  final step = side / faceInputSize;
  // Her hedef piksel için kaynak alanın ortalaması alınır.
  for (var oy = 0; oy < faceInputSize; oy++) {
    final sy0 = (oy * step).floor();
    final sy1 = math.max(sy0 + 1, ((oy + 1) * step).floor());
    for (var ox = 0; ox < faceInputSize; ox++) {
      final sx0 = (ox * step).floor();
      final sx1 = math.max(sx0 + 1, ((ox + 1) * step).floor());
      var sum = 0.0;
      for (var y = sy0; y < sy1; y++) {
        for (var x = sx0; x < sx1; x++) {
          sum += grayAt(x0 + x, y0 + y);
        }
      }
      out[oy * faceInputSize + ox] = sum / ((sy1 - sy0) * (sx1 - sx0)) / 255.0;
    }
  }
  return out;
}
