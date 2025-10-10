import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:verdureira/src/auth/config/CoresCustomizadas.dart';
import 'package:verdureira/src/auth/home/components/tituloCategorias.dart';

class TelaInicial extends StatefulWidget {
  TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  List<String> categorias = [
    'Frutas',
    'Grãos',
    'Verduras',
    'Temperos',
    'Cereais',
  ];

  String categoriaSelecionada = 'Frutas';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //barra de apps
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text.rich(
          TextSpan(
            style: const TextStyle(fontSize: 30),
            children: [
              TextSpan(
                text: 'verdureira',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),

              TextSpan(
                text: 'EcoVida',
                style: TextStyle(
                  color: Corescustomizadas.corCustomizadaContraste,
                ),
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 15, right: 15),
            child: GestureDetector(
              onTap: () {},
              child: Badge(
                backgroundColor: Corescustomizadas.corCustomizadaContraste,
                label: const Text(
                  '3',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
                child: const Icon(Icons.shopping_cart, color: Colors.green),
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          // campo pesquisa
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextFormField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                isDense: true,
                hintText: 'Pequise aqui...',
                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                prefixIcon: Icon(
                  Icons.search,
                  color: Corescustomizadas.corCustomizadaContraste,
                  size: 20,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(60),
                  borderSide: const BorderSide(
                    width: 0,
                    style: BorderStyle.none,
                  ),
                ),
              ),
            ),
          ),

          //categorias
          Container(
            padding: const EdgeInsets.only(left: 25),
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, index) {
                return Titulocategorias(
                  pressionado: () {
                    setState(() {
                      categoriaSelecionada = categorias[index];
                    });
                  },
                  categoria: categorias[index],
                  selecionado: categorias[index] == categoriaSelecionada,
                );
              },
              separatorBuilder: (_, index) => const SizedBox(width: 10),
              itemCount: categorias.length,
            ),
          ),

          //grid
        ],
      ),
    );
  }
}
