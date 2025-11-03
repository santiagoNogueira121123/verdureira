import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';
import 'package:verdureira/src/models/ItensCarrinhoModel.dart';
import 'package:verdureira/src/pages/widgtes_comuns/widgetQuantidade.dart';
import 'package:verdureira/src/services/ServicosUteis.dart';

class TituloCarrinho extends StatefulWidget {
  final ItenscarrinhoModel itemCarrinho;
  final Function(ItenscarrinhoModel) remover;
  final VoidCallback? atualizarTotal;

  const TituloCarrinho({
    super.key,
    required this.itemCarrinho,
    required this.remover,
    required this.atualizarTotal,
  });

  @override
  State<TituloCarrinho> createState() => _TituloCarrinhoState();
}

class _TituloCarrinhoState extends State<TituloCarrinho> {
  final Servicosuteis servicosuteis = Servicosuteis();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      child: ListTile(
        // imagem do produto
        leading: Image.asset(
          widget.itemCarrinho.itemModelo.imagemUrl,
          height: 60,
          width: 60,
          fit: BoxFit.cover,
        ),

        // nome do item
        title: Text(
          widget.itemCarrinho.itemModelo.nomeItem,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              // Preço Total do item em negrito
              servicosuteis.precoParamoeda(widget.itemCarrinho.precoTotal()),
              style: TextStyle(
                color: Corescustomizadas.corCustomizadaComplementar,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              // Preço Unitário para referência
              '${servicosuteis.precoParamoeda(widget.itemCarrinho.itemModelo.preco)} / ${widget.itemCarrinho.itemModelo.unidadeMedida}',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),

        // botão de alterar quantidade (ou outra ação)
        trailing: Widgetquantidade(
          valor: widget.itemCarrinho.quantidade,
          textoSufixo: widget.itemCarrinho.itemModelo.unidadeMedida,
          resultado: (quantidade) {
            setState(() {
              widget.itemCarrinho.quantidade = quantidade;
              if (quantidade == 0) {
                widget.remover(widget.itemCarrinho);
              }
            });
            widget.atualizarTotal?.call();
          },
          removovivel: true,
        ),
      ),
    );
  }
}
