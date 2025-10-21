import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';
import 'package:verdureira/src/models/item_modelo.dart';

class Tituloitem extends StatelessWidget {
  const Tituloitem({super.key, required this.item});

  final ItemModelo item;

  @override
  Widget build(BuildContext context) {
    return Card(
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
              child: Image.asset(
                item.imagemUrl,
                fit: BoxFit.contain,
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
                "R\$ ${item.preco.toStringAsFixed(2)} / ${item.unidadeMedida}",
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
    );
  }
}
