import 'package:amefufuka/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    runApp(const Amefufuka());
  } catch (e) {
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            'Firebase init error:\n$e',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    ));
  }
}

class Amefufuka extends StatelessWidget {
  const Amefufuka({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amefufuka',
      theme : ThemeData (primarySwatch:Colors.red),
      home: LoginScreen(),
    );
  }
}

