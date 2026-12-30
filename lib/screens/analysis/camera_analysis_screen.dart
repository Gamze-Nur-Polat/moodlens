import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/errors.dart';
import '../../models/mood_models.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../journal/journal_edit_screen.dart';
import 'analysis_result_screen.dart';

class CameraAnalysisScreen extends ConsumerStatefulWidget {
  const CameraAnalysisScreen({super.key});

  @override
  ConsumerState<CameraAnalysisScreen> createState() =>
      _CameraAnalysisScreenState();
}

class _CameraAnalysisScreenState extends ConsumerState<CameraAnalysisScreen> {
  bool _busy = false;
  String? _error;

  Future<void> _analyze(ImageSource source) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    String? path;
    try {
      final photo = await ImagePicker().pickImage(
        source: source,
        preferredCameraDevice: CameraDevice.front,
        maxWidth: 1024,
        maxHeight: 1024,
        requestFullMetadata: false,
      );
      if (photo == null) return;
      path = photo.path;
      final EmotionPrediction prediction = await ref
          .read(emotionServiceProvider)
          .analyze(path);
      if (!mounted) return;
      await Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (_) => AnalysisResultScreen(prediction: prediction),
        ),
      );
    } on AppException catch (e) {
      _error = e.message;
    } catch (_) {
      _error = 'Fotoğraf analiz edilemedi. Tekrar deneyin veya elle seçin.';
    } finally {
      // Seçicinin oluşturduğu geçici kopya; galerideki asıl fotoğraf değildir.
      if (path != null) File(path).delete().ignore();
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Duygu analizi')),
    body: PageBody(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.face_retouching_natural, size: 72),
          const SizedBox(height: 16),
          const Text(
            'Yüzün aydınlıkta ve kameraya dönük olsun. Fotoğraf yalnızca telefonunda işlenir ve analizden sonra silinir.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          if (_busy)
            const Center(child: CircularProgressIndicator())
          else ...[
            FilledButton.icon(
              onPressed: () => _analyze(ImageSource.camera),
              icon: const Icon(Icons.photo_camera_outlined),
              label: const Text('Fotoğraf çek'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => _analyze(ImageSource.gallery),
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Galeriden seç'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const JournalEditScreen(),
                ),
              ),
              child: const Text('Kamera kullanmadan seç'),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 16),
            Text(
              _error!,
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
    ),
  );
}
