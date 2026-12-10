import 'package:material_ui/material_ui.dart';

import 'screens/abertura_tela.dart';
import 'services/api_finguard.dart';
import 'services/seletor_imagem.dart';
import 'state/app_estado.dart';
import 'state/escopo.dart';
import 'state/toast_controlador.dart';
import 'utils/tema.dart';
import 'widgets/toast.dart';

class FinGuardApp extends StatefulWidget {
  const FinGuardApp({super.key, this.api, this.seletorImagem});

  final ApiFinGuard? api;
  final SeletorImagem? seletorImagem;

  @override
  State<FinGuardApp> createState() => _FinGuardAppState();
}

class _FinGuardAppState extends State<FinGuardApp> {
  late final ToastControlador _toast;
  late final AppEstado _estado;

  @override
  void initState() {
    super.initState();
    _toast = ToastControlador();
    _estado = AppEstado(
      api: widget.api ?? ApiFinGuard(),
      seletorImagem: widget.seletorImagem ?? SeletorImagemGaleria(),
      toast: _toast,
    );
  }

  @override
  void dispose() {
    _estado.dispose();
    _toast.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Escopo(
      estado: _estado,
      child: MaterialApp(
        title: 'FinGuard',
        debugShowCheckedModeBanner: false,
        theme: criarTema(),
        locale: const Locale('pt', 'BR'),
        supportedLocales: const [Locale('pt', 'BR')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        builder: (context, child) =>
            ToastCamada(controlador: _toast, child: child!),
        home: const AberturaTela(),
      ),
    );
  }
}
