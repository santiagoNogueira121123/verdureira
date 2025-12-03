import 'package:flutter/material.dart';
import 'package:verdureira/src/pages/widgtes_comuns/CampoDeTextoCustomizado.dart';
import 'package:verdureira/src/config/dataApp.dart' as dataApp;

class Telaperfil extends StatelessWidget {
  const Telaperfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil de usuário'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.logout))],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
        children: [
          //Email
          Campodetextocustomizado(
            somenteLeitura: true,
            valorInicial: dataApp.usuariomodelo.email,
            icone: Icons.email,
            label: 'E-mail',
          ),

          //Nome
          Campodetextocustomizado(
            somenteLeitura: true,
            valorInicial: dataApp.usuariomodelo.nome,
            icone: Icons.person,
            label: 'Nome',
          ),

          //Celular
          Campodetextocustomizado(
            somenteLeitura: true,
            valorInicial: dataApp.usuariomodelo.telefone,
            icone: Icons.phone,
            label: 'Celular',
          ),

          //CPF
          Campodetextocustomizado(
            somenteLeitura: true,
            valorInicial: dataApp.usuariomodelo.cpf,
            icone: Icons.file_copy,
            label: 'CPF',
            secreto: true,
          ),

          //Atualizar senha
          SizedBox(
            height: 50,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.green),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () => atualizarSenha(context),
              child: const Text('Atualizar senha'),
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> atualizarSenha(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              // conteúdo principal
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // título
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        'Atualização de senha',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // senha atual
                    const Campodetextocustomizado(
                      secreto: true,
                      icone: Icons.lock_outline,
                      label: 'Senha atual',
                    ),

                    // nova senha
                    const Campodetextocustomizado(
                      secreto: true,
                      icone: Icons.lock_outline,
                      label: 'Nova senha',
                    ),

                    // confirmação da senha
                    const Campodetextocustomizado(
                      secreto: true,
                      icone: Icons.lock_outline,
                      label: 'Confirma nova senha',
                    ),

                    // botão de confirmação
                    SizedBox(
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text('Atualizar'),
                      ),
                    ),
                  ],
                ),
              ),

              // botão de fechar (fica sobreposto no canto superior direito)
              Positioned(
                top: 5,
                right: 2,
                child: IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
