import 'package:firebase_core/firebase_core.dart';

/// Değerler Firebase konsolundan indirilen google-services.json dosyasından
/// alınır. Bunlar gizli anahtar değildir; veriyi firestore.rules korur.
const firebaseOptions = FirebaseOptions(
  apiKey: 'BURAYA_API_KEY',
  appId: 'BURAYA_APP_ID',
  messagingSenderId: 'BURAYA_SENDER_ID',
  projectId: 'BURAYA_PROJECT_ID',
);
