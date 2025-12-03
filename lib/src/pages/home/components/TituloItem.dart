import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';
import 'package:verdureira/src/models/item_modelo.dart';
import 'package:verdureira/src/pages/produtos/TelaProduto.dart';
import 'package:verdureira/src/services/ServicosUteis.dart';

class Tituloitem extends StatelessWidget {
  Tituloitem({super.key, required this.item});

  final ItemModelo item;
  Servicosuteis servicosuteis = Servicosuteis();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //conteúdo
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (c) {
                  return Telaproduto(item: item);
                },
              ),
            );
          },
          child: Card(
            elevation: 1,
            shadowColor: Colors.grey.shade300,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 🖼️ Imagem
                  Flexible(
                    flex: 5,
                    child: Hero(
                      tag: item.imagemUrl,
                      child: Image.asset(item.imagemUrl, fit: BoxFit.contain),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // 📝 Nome
                  Flexible(
                    flex: 2,
                    child: Text(
                      item.nomeItem,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  // 💰 Preço
                  Flexible(
                    flex: 2,
                    child: Text(
                      servicosuteis.precoParamoeda(item.preco),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Corescustomizadas.corCustomizadaContraste,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        //botão carrinho
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: () {},

            child: Container(
              height: 40,
              width: 35,

              decoration: BoxDecoration(
                color: Corescustomizadas.corCustomizadaComplementar,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  topRight: Radius.circular(20),
                ),
              ),

              child: const Icon(
                Icons.add_shopping_cart_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
