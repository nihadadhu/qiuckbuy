import 'package:flutter/material.dart';
import 'package:quikbuy/provider/category_provider.dart';
import 'package:quikbuy/provider/product_provider.dart';
import 'package:quikbuy/screens/login_screens.dart';
import 'package:provider/provider.dart';
import 'package:quikbuy/provider/auth_provdier.dart';


void main() {
  runApp(
  MultiProvider(providers: [
    ChangeNotifierProvider<AuthProvider>(create: (_)=> AuthProvider()..loadToken()),
    ChangeNotifierProvider<CategoryProvider>(create: (_)=> CategoryProvider()),
    ChangeNotifierProvider<ProductProvider>(create: (context) => ProductProvider()),
  ],
  child: MyApp(),)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // title: 'Flutter Demo',
      theme: ThemeData(
       
       
      ),
      home: LoginScreen(),
    );
  }
}

