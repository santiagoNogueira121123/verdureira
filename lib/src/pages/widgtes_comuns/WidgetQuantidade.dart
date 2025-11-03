import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';

class Widgetquantidade extends StatelessWidget {
  final int valor;
  final textoSufixo;
  final Function(int quantidade) resultado;
  final bool removovivel;

  const Widgetquantidade({
    super.key,
    required this.valor,
    required this.textoSufixo,
    required this.resultado,
    this.removovivel = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            spreadRadius: 1,
            blurRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          //botão diminuir
          _WidgetQuantidade(
            
            data: !removovivel || valor >1 ? Icons.remove : Icons.delete_forever,
            cor:  !removovivel || valor > 1 ? Colors.grey : Colors.red,
            
            pressionado: () {
              if (valor == 1 && !removovivel) return; // impede ir abaixo de 1
              int resultadoContagem = valor - 1;
              resultado(resultadoContagem);
            },
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              '$valor$textoSufixo',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),

          // Botão adicionar
          _WidgetQuantidade(
            data: Icons.add,
            cor: Corescustomizadas.corCustomizadaComplementar,
            pressionado: () {
              int resultadoContagem = valor + 1;
              resultado(resultadoContagem);
            },
          ),
        ],
      ),
    );
  }
}

class _WidgetQuantidade extends StatelessWidget {
  final Color cor;
  final IconData data;
  final VoidCallback pressionado;

  const _WidgetQuantidade({
    super.key,
    required this.cor,
    required this.data,
    required this.pressionado,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: pressionado,
        child: Ink(
          height: 25,
          width: 25,
          decoration: BoxDecoration(color: cor, shape: BoxShape.circle),
          child: Icon(data, color: Colors.white, size: 16),
        ),
      ),
    );
  }
}
