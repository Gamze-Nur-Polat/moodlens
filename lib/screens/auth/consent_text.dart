import 'package:flutter/material.dart';

class ConsentText extends StatelessWidget {
  const ConsentText({super.key});

  @override
  Widget build(BuildContext context) => const Card(
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Text(
        'Verileriniz nasıl kullanılır?\n\n'
        '• Yüz fotoğrafınız yalnızca telefonunuzda işlenir, sunucuya gönderilmez ve analizden sonra silinir.\n'
        '• Duygu sonucu ve günlükleriniz hesabınıza kaydedilir.\n'
        '• Danışmanınız yalnızca paylaştığınız kayıtları görür.\n'
        '• Genel istatistikler için kimliğinizi içermeyen günlük sayaçlar tutulur.\n\n'
        'MoodLens teşhis koymaz ve acil yardım hizmeti değildir. Acil durumda 112’yi arayın.',
      ),
    ),
  );
}
