import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

// هذا الملف يحتوي على إعدادات الربط مع مشروع Firebase الخاص بك
// ملاحظة: يجب استبدال القيم أدناه بالقيم الحقيقية من وحدة تحكم Firebase (Firebase Console)

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: 'AIzaSyA-EXAMPLE-KEY',
      appId: '1:1234567890:android:abc123def456',
      messagingSenderId: '1234567890',
      projectId: 'flutter-firebase-assignment-demo',
      storageBucket: 'flutter-firebase-assignment-demo.appspot.com',
    );
  }
}
