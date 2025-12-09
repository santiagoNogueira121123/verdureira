import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';
import 'package:verdureira/src/models/ItensCarrinhoModel.dart';
import 'package:verdureira/src/pages/carrinho/components/TituloCarrinho.dart';
import 'package:verdureira/src/pages/widgtes_comuns/janelaPagamento.dart';
import 'package:verdureira/src/services/ServicosUteis.dart';
import 'package:verdureira/src/config/dataApp.dart' as dataApp;

class Telacarrinho extends StatefulWidget {
  const Telacarrinho({super.key});

  @override
  State<Telacarrinho> createState() => _TelacarrinhoState();
}

class _TelacarrinhoState extends State<Telacarrinho> {
  final Servicosuteis servicosuteis = Servicosuteis();

  void removerItemCarrinho(ItenscarrinhoModel itemCarrinho) {
    setState(() {
      dataApp.itensCarrinho.remove(itemCarrinho);
    });
  }

  double precoTotalCarrinho() {
    double total = 0;

    for (var itemModelo in dataApp.itensCarrinho) {
      total += itemModelo.precoTotal();
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carrinho')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: dataApp.itensCarrinho.length,
                itemBuilder: (_, index) {
                  return TituloCarrinho(
                    itemCarrinho: dataApp.itensCarrinho[index],
                    remover: removerItemCarrinho,
                    atualizarTotal: () {
                      setState(() {});
                    },
                  );
                },
              ),
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 3,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Total geral', style: TextStyle(fontSize: 12)),
                    Text(
                      servicosuteis.precoParamoeda(precoTotalCarrinho()),
                      style: TextStyle(
                        fontSize: 23,
                        color: Corescustomizadas.corCustomizadaComplementar,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Corescustomizadas.corCustomizadaComplementar,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () async {
                          final bool? resultado = await confirmacaoPedido();
                          
                          if (resultado ?? false) {
                            showDialog(
                              context: context,
                              builder: (_) {
                                return Janelapagamento(
                                  pedido: dataApp.pedidos.first,
                                );
                              },
                            );
                          }
                        },
                        child: const Text(
                          'Concluir pedido',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool?> confirmacaoPedido() {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Confirmação'),
          content: const Text('Deseja realmente concluir o pedido?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text('Não'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () async {
                Navigator.of(context).pop(true);
              },
              child: const Text(
                'Concluir pedido',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        );
      },
    );
  }
}
