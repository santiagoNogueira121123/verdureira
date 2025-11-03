import 'package:flutter/material.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';
import 'package:verdureira/src/models/item_modelo.dart';
import 'package:verdureira/src/pages/widgtes_comuns/WidgetQuantidade.dart';
import 'package:verdureira/src/services/ServicosUteis.dart';

class Telaproduto extends StatefulWidget {
  Telaproduto({super.key, required this.item});

  final ItemModelo item;

  @override
  State<Telaproduto> createState() => _TelaprodutoState();
}

class _TelaprodutoState extends State<Telaproduto> {
  final Servicosuteis servicosuteis = Servicosuteis();

  int QuantidadeItemCarrinho = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withAlpha(230),
      body: Stack(
        children: [
          // Conteúdo principal
          Column(
            children: [
              // Imagem principal com animação Hero
              Expanded(
                child: Hero(
                  tag: widget.item.imagemUrl,
                  child: Image.asset(widget.item.imagemUrl),
                ),
              ),

              // Detalhes do produto
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(50),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        offset: const Offset(0, -1),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.item.nomeItem,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Widgetquantidade(
                            textoSufixo: widget.item.unidadeMedida,
                            valor: QuantidadeItemCarrinho,
                            resultado: (quantidade) {
                              setState(() {
                                QuantidadeItemCarrinho = quantidade;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Preço
                      Text(
                        servicosuteis.precoParamoeda(widget.item.preco),
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Corescustomizadas.corCustomizadaComplementar,
                        ),
                      ),

                      // Descrição
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: SingleChildScrollView(
                            child: Text(
                              widget.item.descricao,
                              style: const TextStyle(height: 1.5),
                            ),
                          ),
                        ),
                      ),

                      // Botão "Adicionar ao carrinho"
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: SizedBox(
                          height: 55,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  Corescustomizadas.corCustomizadaComplementar,
                              elevation: 4,
                              shadowColor: Colors.black.withOpacity(0.2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            onPressed: () {},
                            icon: const Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.white,
                            ),
                            label: const Text(
                              'Adicionar ao carrinho',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Botão de voltar
          Positioned(
            left: 12,
            top: 35,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.black87,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
