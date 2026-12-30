import 'package:firebase_core/firebase_core.dart';

/// Değerler Firebase konsolundan indirilen google-services.json dosyasından
/// alınır. Bunlar gizli anahtar değildir; veriyi firestore.rules korur.
const firebaseOptions = FirebaseOptions(
  apiKey: 'AIzaSyCOEFbjQD2sjqZmY2ZrJtoJSr_nY7zvOa8',
  appId: '1:789787330904:android:d1f2097c514a67db6d7d2d',
  messagingSenderId: '789787330904',
  projectId: 'moodlens-c6451',
);
