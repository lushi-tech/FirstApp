import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:app/screens/main_screen.dart';
import 'package:app/providers/cart_provider.dart';

void main() {
  runApp(const VirtualAcademyApp());
}

class VirtualAcademyApp extends StatelessWidget {
  const VirtualAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Glamour Home',
        theme: ThemeData(
          primarySwatch: Colors.green,
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          fontFamily: 'Arial',
        ),
        home: const MainScreen(), // ose LoginScreen() nëse ke autentikim lokal
      ),
    );
  }
}
