import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyC1JtPZVVhhzKm0nxr8QG93tTP5TaWkw84",
            authDomain: "aikaiwa-proj.firebaseapp.com",
            projectId: "aikaiwa-proj",
            storageBucket: "aikaiwa-proj.firebasestorage.app",
            messagingSenderId: "686521591383",
            appId: "1:686521591383:web:8efc23df3fef187e0e2512",
            measurementId: "G-5WFTE4K241"));
  } else {
    await Firebase.initializeApp();
  }
}
