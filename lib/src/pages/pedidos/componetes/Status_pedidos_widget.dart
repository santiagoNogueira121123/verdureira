import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';

class StatusPedidosWidget extends StatelessWidget {
  final String status;
  final bool expirado;

  final Map<String, int> todosStatus = <String, int>{
    'pedidoConfirmado': 1,
    'reembolso': 2,
    'PagamentoExpirado': 3,
    'pago  ': 4,
    'entregue': 5,
  };

  int get statusAtual => todosStatus[status]!;

  StatusPedidosWidget({
    super.key,
    required this.expirado,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _statusDot(
          ativo: true, 
          titulo: "pedido confirmado"
          ),

        const _DivisorCustomizado(),

        if (statusAtual == 2) ...[
          const _statusDot(
            ativo: true, 
            titulo: "Valor Estornado",
            backgroundColor: Colors.orange
            ),
      ],  
      ]
    );
  }
}

class _DivisorCustomizado extends StatelessWidget {
  const _DivisorCustomizado({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      height: 10,
      width: 2,
      color: Colors.grey.shade300,
    );
  }
}

class _statusDot extends StatelessWidget {
  final bool ativo;
  final String titulo;
  final Color? backgroundColor;

  const _statusDot({Key? key, required this.ativo, required this.titulo,   this.backgroundColor})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //dot
        Container(
          alignment: Alignment.center,
          height: 20,
          width: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Corescustomizadas.corCustomizadaComplementar,
            ),
            color: ativo
                ? backgroundColor ?? Corescustomizadas.corCustomizadaComplementar
                : Colors.transparent,
          ),
          child: ativo
              ? const Icon(Icons.check, size: 13, color: Colors.white)
              : const SizedBox.shrink(),
        ),

        const SizedBox(width: 8),

        // Texto
        Flexible(
          child: Text(
            titulo,
            style: const TextStyle(fontSize: 13),
            softWrap: true,
          ),
        ),
      ],
    );
  }
}
