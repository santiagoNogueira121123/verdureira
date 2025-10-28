import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';

class Widgetquantidade extends StatelessWidget {
  const Widgetquantidade({super.key});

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
        children: [
          _WidgetQuantidade(
            data: Icons.remove,
            cor: Colors.grey,
            pressionado: () {},
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              '1kg',
              style: TextStyle(
                fontSize: 15, 
                fontWeight: FontWeight.bold
                ),
            ),
          ),

          _WidgetQuantidade(
            data: Icons.add,
            cor: Corescustomizadas.corCustomizadaComplementar,
            pressionado: () {},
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
