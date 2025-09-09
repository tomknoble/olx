import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'registration_page.dart';
import 'login_page.dart';
import 'bottom_nav_bar_example.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OLX App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      // Use initialRoute instead of home:
      initialRoute: '/register',

      // Define all routes here:
      routes: {
        '/register': (context) => RegistrationPage(),
        '/login':    (context) => LoginPage(),
        '/main':     (context) => bottom_nav_bar_example(),
      },
    );
  }
}


// Uncomment and configure Firebase initialization if needed
// if (kIsWeb) {
//   await Firebase.initializeApp(
//     options: FirebaseOptions(
//       apiKey: "AIzaSyCv1XB1x9wpARh9R9cD0X0KF4GXMzp4fTE",
//       authDomain: "olxx-31420.firebaseapp.com",
//       projectId: "olxx-31420",
//       storageBucket: "olxx-31420.appspot.com",
//       messagingSenderId: "386479524275",
//       appId: "1:386479524275:web:6613921caf3a59239ca3c6",
//       measurementId: "G-3EGDDP785",
//     ),
//   );
// } else {
//   await Firebase.initializeApp();
// }