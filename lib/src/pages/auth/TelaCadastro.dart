import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:verdureira/src/pages/home/components/CampoDeTextoCustomizado.dart';

class Telacadastro extends StatelessWidget {
  Telacadastro({super.key});

  final cpfMascara = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {'#': RegExp(r'[0-9]')},
  );
  
  final telefoneMascara = MaskTextInputFormatter(
    mask: '## # ####-####',
    filter: {'#': RegExp(r'[0-9]')},
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                // botão de voltar
                Padding(
                  padding: const EdgeInsets.only(top: 40, left: 16),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                // Cabeçalho com altura fixa
                SizedBox(
                  height: 200,
                  child: Center(
                    child: Text(
                      'cadastro',
                      style: TextStyle(color: Colors.white, fontSize: 35),
                    ),
                  ),
                ),

                // Espaçamento opcional extra
                const SizedBox(height: 20),

                // Formulário
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 40,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(45),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Campodetextocustomizado(
                        icone: Icons.email,
                        label: 'email',
                      ),
                      const Campodetextocustomizado(
                        icone: Icons.lock,
                        label: 'senha',
                        secreto: true,
                      ),
                      const Campodetextocustomizado(
                        icone: Icons.person,
                        label: 'nome',
                      ),
                      Campodetextocustomizado(
                        icone: Icons.phone,
                        label: 'celular',
                        inputFormatters: [telefoneMascara],
                      ),
                       Campodetextocustomizado(
                        icone: Icons.file_copy,
                        label: 'cpf',
                        inputFormatters: [cpfMascara],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'cadastra usuário',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
