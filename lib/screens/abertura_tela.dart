import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../state/escopo.dart';
import 'principal_tela.dart';

class AberturaTela extends StatefulWidget {
  const AberturaTela({super.key});

  @override
  State<AberturaTela> createState() => _AberturaTelaState();
}

class _AberturaTelaState extends State<AberturaTela> {
  late final Timer _temporizador;

  @override
  void initState() {
    super.initState();
    Escopo.ler(context).iniciar();
    _temporizador = Timer(const Duration(seconds: 2), _abrirInicio);
  }

  void _abrirInicio() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const PrincipalTela()),
    );
  }

  @override
  void dispose() {
    _temporizador.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/fundos/fundo_ondas_rodape.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(
                  'assets/logo/logo_vertical_slogan_fundo_escuro.png',
                  key: const Key('logotipo'),
                  width: 420,
                  semanticLabel: 'FinGuard',
                ),
                const SizedBox(height: 72),
                const SizedBox(
                  width: 300,
                  child: LinearProgressIndicator(
                    minHeight: 8,
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                    color: Color(0xFF35D9F3),
                    backgroundColor: Colors.white24,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Carregando...',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
