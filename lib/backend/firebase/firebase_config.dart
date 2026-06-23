import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyChVylv0bm3g39Zb71AkHnjjNZ97LBvpVY",
            authDomain: "leblon-app-build-h0vzr3.firebaseapp.com",
            projectId: "leblon-app-build-h0vzr3",
            storageBucket: "leblon-app-build-h0vzr3.firebasestorage.app",
            messagingSenderId: "898283923055",
            appId: "1:898283923055:web:68078e428d3cbe027e0f9a"));
  } else {
    await Firebase.initializeApp();
  }
}
