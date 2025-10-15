import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:verdureira/src/pages/auth/TelaCadastro.dart';
import 'package:verdureira/src/pages/base/TelaBase.dart';
import 'package:verdureira/src/pages/home/components/CampoDeTextoCustomizado.dart';
import 'package:verdureira/src/config/CoresCustomizadas.dart';


class TelaLogin extends StatelessWidget {
  const TelaLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: SafeArea(
        child: Column(
          children: [
            // Espaço superior
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 30),
            ),

            // nome do app
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      style: const TextStyle(fontSize: 40),
                      children: [
                        const TextSpan(
                          //nome do app
                          text: 'Verdureira',
                          style: TextStyle(
                            color: Colors.white,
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

                  //categorias
                  SizedBox(
                    height: 30,
                    child: DefaultTextStyle(
                      style: const TextStyle(fontSize: 25),
                      child: AnimatedTextKit(
                        pause: Duration.zero,
                        repeatForever: true,
                        animatedTexts: [
                          FadeAnimatedText("Frutas"),
                          FadeAnimatedText("Verduras"),
                          FadeAnimatedText("Legumes"),
                          FadeAnimatedText("Carnes"),
                          FadeAnimatedText("Cereais"),
                          FadeAnimatedText("Laticínios"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Formulario
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(45)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 20,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Input email
                        Campodetextocustomizado(
                          icone: Icons.email,
                          label: "Email",
                          secreto: false,
                        ),
                        const SizedBox(height: 16),

                        // Input senha
                        Campodetextocustomizado(
                          icone: Icons.lock,
                          label: "Senha",
                          secreto: true,
                        ),
                        const SizedBox(height: 24),

                        // Botão Login
                        SizedBox(
                          height: 45,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            onPressed: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (c) {
                                    return const Telabase();
                                  },
                                ),
                              );
                            },
                            child: const Text(
                              'Entrar',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Esqueceu a senha
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              foregroundColor:
                                  Corescustomizadas.corCustomizadaContraste,
                            ),
                            child: const Text('Esqueceu a senha?'),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Linha divisora
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: Colors.grey.withAlpha(90),
                                thickness: 2,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child: Text('ou'),
                            ),
                            Expanded(
                              child: Divider(
                                color: Colors.grey.withAlpha(90),
                                thickness: 2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Botão Criar conta
                        SizedBox(
                          height: 45,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                width: 2,
                                color: Colors.green,
                              ),
                              foregroundColor: Colors.black,
                            ),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Telacadastro();
                                  },
                                ),
                              );
                            },
                            child: const Text('Criar conta'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

