import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD9VMuDHdx1K2hOEpKNrszjt5MiA6SSA2E",
            authDomain: "dawa-ca263.firebaseapp.com",
            projectId: "dawa-ca263",
            storageBucket: "dawa-ca263.appspot.com",
            messagingSenderId: "103718044142",
            appId: "1:103718044142:web:cc88f62dda7f1a04c30eff",
            measurementId: "G-XPQ6X4R0N0"));
  } else {
    await Firebase.initializeApp();
  }
}
