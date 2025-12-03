import 'package:flutter/material.dart';
import 'package:verdureira/src/pages/auth/TelaLogin.dart';
import 'package:verdureira/src/pages/carrinho/TelaCarrinho.dart';
import 'package:verdureira/src/pages/home/Tela_inicial.dart';
import 'package:verdureira/src/pages/pedidos/TelaPedidos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white.withAlpha(190),
      ),
      debugShowCheckedModeBanner: false,
      home: const  Telapedidos(),
    );
  }
}
