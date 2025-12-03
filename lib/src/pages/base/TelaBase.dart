import 'package:flutter/material.dart';
import 'package:verdureira/src/pages/carrinho/TelaCarrinho.dart';
import 'package:verdureira/src/pages/home/Tela_inicial.dart';
import 'package:verdureira/src/pages/pedidos/TelaPedidos.dart';
import 'package:verdureira/src/pages/perfil/TelaPerfil.dart';

class Telabase extends StatefulWidget {
  const Telabase({super.key});

  @override
  State<Telabase> createState() => _TelabaseState();
}

class _TelabaseState extends State<Telabase> {
  int currentIndex = 0;
  final controladorPaginas = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controladorPaginas,
        physics: NeverScrollableScrollPhysics(),
        children: const [
          TelaInicial(),
          Telacarrinho(),
          Telapedidos(),
          Telaperfil(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
            controladorPaginas.jumpToPage(index);
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.green,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white.withAlpha(100),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Carrinho',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Pedidos'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
