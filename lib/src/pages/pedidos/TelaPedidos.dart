import 'package:flutter/material.dart';
import 'package:verdureira/src/config/dataApp.dart' as appData;
import 'package:verdureira/src/pages/pedidos/componetes/TituloPedidos.dart';

class Telapedidos extends StatelessWidget {
  const Telapedidos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("pedidos")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        separatorBuilder: (_, index) => SizedBox(height: 10),
        itemBuilder: (_, index) =>    TituloPedidos(pedidos: appData.pedidos[index],),
        itemCount: appData.pedidos.length,
      ),
    );
  }
}
