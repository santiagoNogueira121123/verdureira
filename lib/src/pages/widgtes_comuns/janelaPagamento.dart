import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:verdureira/src/models/PedidoModelo.dart';
import 'package:verdureira/src/services/ServicosUteis.dart';

class Janelapagamento extends StatelessWidget {
  final PedidoModelo pedido;

  Janelapagamento({super.key, required this.pedido});

  final Servicosuteis servicosUteis = Servicosuteis();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          //conteudo
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //titulo
                const Padding(
                  padding: const EdgeInsetsGeometry.symmetric(vertical: 10),
                  child: const Text(
                    "Pagamento com pix",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),

                //qr-code
                QrImageView(
                  data: '1234567890',
                  version: QrVersions.auto,
                  size: 200.0,
                ),
                //vencimento
                Text(
                  "Vencimento: ${servicosUteis.formatarDataHora(pedido.dataVencimento)}",
                  style: const TextStyle(fontSize: 12),
                ),

                //total
                Text(
                  "Total: ${servicosUteis.precoParamoeda(pedido.totalPedido)}",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                //botão copia e cola
                OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    side: const BorderSide(width: 2, color: Colors.green),
                  ),
                  icon: const Icon(Icons.copy, size: 15),
                  label: const Text(
                    "Copiar Código Pix",
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.close),
            ),
          ),
        ],
      ),
    );
  }
}
