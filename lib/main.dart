import 'package:flutter/material.dart';
import 'package:quikbuy/screens/login_screens.dart';
import 'package:provider/provider.dart';
import 'package:quikbuy/provider/auth_provdier.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider()..loadToken(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       
       
      ),
      home: LoginScreen(),
    );
  }
}

