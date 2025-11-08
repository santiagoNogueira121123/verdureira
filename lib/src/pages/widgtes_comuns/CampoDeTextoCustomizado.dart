import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Campodetextocustomizado extends StatefulWidget {
  final IconData icone;
  final String label;
  final bool secreto;
  final List<TextInputFormatter>? inputFormatters;
  final String? valorInicial;
  final bool somenteLeitura;

  const Campodetextocustomizado({
    super.key,
    required this.icone,
    required this.label,
    this.secreto = false,
    this.inputFormatters,
    this.valorInicial,
    this.somenteLeitura = false,
  });

  @override
  State<Campodetextocustomizado> createState() =>
      _CampodetextocustomizadoState();
}

class _CampodetextocustomizadoState extends State<Campodetextocustomizado> {
  bool visivel = false;

  @override
  void initState() {
    super.initState();

    visivel = widget.secreto;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        readOnly: widget.somenteLeitura,
        initialValue: widget.valorInicial,
        inputFormatters: widget.inputFormatters,
        obscureText: visivel,
        decoration: InputDecoration(
          prefixIcon: Icon(widget.icone),
          suffixIcon: widget.secreto
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      visivel = !visivel;
                    });
                  },
                  icon: Icon(visivel ? Icons.visibility : Icons.visibility_off),
                )
              : null,
          labelText: widget.label,
          isDense: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
    );
  }
}
