import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';

class _DivisorCustomizado extends StatelessWidget {
  final bool ativo;

  const _DivisorCustomizado({super.key, this.ativo = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      height: 8,
      width: 2,
      color: ativo
          ? Corescustomizadas.corCustomizadaComplementar
          : Colors.grey.shade300,
    );
  }
}

class _statusDot extends StatelessWidget {
  final bool ativo;
  final String titulo;
  final Color? backgroundColor;

  const _statusDot({
    Key? key,
    required this.ativo,
    required this.titulo,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color dotColor = ativo
        ? backgroundColor ?? Corescustomizadas.corCustomizadaComplementar
        : Colors.transparent;

    final Color borderColor = ativo
        ? backgroundColor ?? Corescustomizadas.corCustomizadaComplementar
        : Colors.grey.shade400;

    return Row(
      children: [
        // O Dot (Círculo)
        Container(
          alignment: Alignment.center,
          height: 20,
          width: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: borderColor),
            color: dotColor,
          ),
          child: ativo
              ? const Icon(Icons.check, size: 13, color: Colors.white)
              : const SizedBox.shrink(),
        ),

        const SizedBox(width: 8),

        Flexible(
          child: Text(
            titulo,
            style: TextStyle(
              fontSize: 13,
              color: ativo ? Colors.black : Colors.grey.shade600,
            ),
            softWrap: true,
          ),
        ),
      ],
    );
  }
}

class StatusPedidosWidget extends StatelessWidget {
  final String status;
  final bool expirado;

  final Map<String, int> todosStatus = <String, int>{
    'pagamento_pendente': 0,
    'estonado': 1,
    'preprarando_compra': 2,
    'enviado': 3,
    'entregue': 4,
  };

  int get statusAtual => todosStatus[status]!;

  StatusPedidosWidget({
    super.key,
    required this.expirado,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final bool pagamentoConfirmado =
        statusAtual >= 0 && statusAtual != 1 && !expirado;
    final bool preparandoEnvio =
        statusAtual >= 2 && statusAtual != 1 && !expirado;
    final bool enviado = statusAtual >= 3 && statusAtual != 1 && !expirado;
    final bool entregue = statusAtual >= 4 && statusAtual != 1 && !expirado;

    if (statusAtual == 1 || expirado) {
      final Color corExcecao = statusAtual == 1 ? Colors.orange : Colors.red;
      final String tituloExcecao = statusAtual == 1
          ? "Valor Estornado"
          : "PIX Expirado";

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _statusDot(ativo: true, titulo: "Pedido Confirmado"),

          const _DivisorCustomizado(ativo: true),

          _statusDot(
            ativo: true,
            titulo: tituloExcecao,
            backgroundColor: corExcecao,
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _statusDot(
          ativo: pagamentoConfirmado,
          titulo: statusAtual == 0
              ? "Aguardando Pagamento"
              : "Pedido Confirmado",
        ),

        _DivisorCustomizado(ativo: statusAtual > 0),

        _statusDot(ativo: preparandoEnvio, titulo: "Preparando Compra"),

        _DivisorCustomizado(ativo: preparandoEnvio),

        _statusDot(ativo: enviado, titulo: "Pedido Enviado"),

        _DivisorCustomizado(ativo: enviado),

        _statusDot(ativo: entregue, titulo: "Pedido Entregue"),
      ],
    );
  }
}
