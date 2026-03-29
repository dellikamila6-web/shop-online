import 'package:flutter/material.dart';
import 'package:shop_online/screens/auth-screen.dart';
import 'package:shop_online/screens/home_screen.dart'; // Vérifie bien que le nom du fichier est correct

void main() {
    WidgetsFlutterBinding.ensureInitialized();
    runApp(const MyApp());
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Shop Online Cameroun',
            theme: ThemeData(
                useMaterial3: true,
                primarySwatch: Colors.orange,
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
            ),
            // On utilise HomeScreen() car c'est le nom de la classe dans ton fichier home_screen.dart
            home: const HomeScreen(),
        );
    }
}