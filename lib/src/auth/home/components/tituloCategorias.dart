import 'package:flutter/material.dart';
import 'package:verdureira/src/auth/config/CoresCustomizadas.dart';

class Titulocategorias extends StatelessWidget {
  const Titulocategorias({
    super.key,
    required this.categoria,
    required this.selecionado,
    required this.pressionado,
  });

  final String categoria;
  final bool selecionado;
  final VoidCallback pressionado;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: pressionado,
      child: Align(
        alignment: Alignment.center,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: selecionado
                ? Corescustomizadas.corCustomizadaComplementar
                : Colors.transparent,
          ),
          child: Text(
            categoria,
            style: TextStyle(
              color: selecionado
                  ? Colors.white
                  : Corescustomizadas.corCustomizadaContraste,
              fontWeight: FontWeight.bold,
              fontSize: selecionado ? 16 : 14,
            ),
          ),
        ),
      ),
    );
  }
}
