import 'package:material_ui/material_ui.dart';

import '../utils/tema.dart';
import '../widgets/icone.dart';
import 'configuracoes_tela.dart';
import 'inicio_tela.dart';
import 'transacoes_tela.dart';

class PrincipalTela extends StatefulWidget {
  const PrincipalTela({super.key});

  @override
  State<PrincipalTela> createState() => _PrincipalTelaState();
}

class _PrincipalTelaState extends State<PrincipalTela> {
  static const _abaInicio = 0;
  static const _abaTransacoes = 1;

  int _aba = _abaInicio;

  void _abrirAba(int aba) => setState(() => _aba = aba);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _aba == _abaInicio,
      onPopInvokedWithResult: (saiu, _) {
        if (!saiu) _abrirAba(_abaInicio);
      },
      child: Scaffold(
        body: switch (_aba) {
          _abaInicio => InicioTela(aoVerTodas: () => _abrirAba(_abaTransacoes)),
          _abaTransacoes => TransacoesTela(
            aoVoltar: () => _abrirAba(_abaInicio),
          ),
          _ => const ConfiguracoesTela(),
        },
        bottomNavigationBar: NavigationBar(
          height: 88,
          backgroundColor: Colors.white,
          indicatorColor: Cores.azulClaro,
          selectedIndex: _aba,
          onDestinationSelected: _abrirAba,
          destinations: const [
            NavigationDestination(
              key: Key('aba_inicio'),
              icon: Icone('inicio', cor: Cores.textoSecundario),
              selectedIcon: Icone('inicio', cor: Cores.azulEscuro),
              label: 'Início',
            ),
            NavigationDestination(
              key: Key('aba_transacoes'),
              icon: Icone('lista', cor: Cores.textoSecundario),
              selectedIcon: Icone('lista', cor: Cores.azulEscuro),
              label: 'Transações',
            ),
            NavigationDestination(
              key: Key('aba_configuracoes'),
              icon: Icone('configuracoes', cor: Cores.textoSecundario),
              selectedIcon: Icone('configuracoes', cor: Cores.azulEscuro),
              label: 'Configurações',
            ),
          ],
        ),
      ),
    );
  }
}
