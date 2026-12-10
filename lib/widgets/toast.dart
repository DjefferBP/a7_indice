import 'package:material_ui/material_ui.dart';

import '../state/toast_controlador.dart';

class ToastCamada extends StatelessWidget {
  const ToastCamada({
    super.key,
    required this.controlador,
    required this.child,
  });

  final ToastControlador controlador;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned(
          left: 32,
          right: 32,
          bottom: 132,
          child: IgnorePointer(
            child: ListenableBuilder(
              listenable: controlador,
              builder: (context, _) {
                final mensagem = controlador.mensagem;
                if (mensagem == null) return const SizedBox.shrink();
                return Center(child: _ToastMensagem(mensagem));
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ToastMensagem extends StatelessWidget {
  const _ToastMensagem(this.mensagem);

  final String mensagem;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Material(
        key: const Key('toast'),
        color: const Color(0xFF1E293B),
        elevation: 6,
        borderRadius: BorderRadius.circular(28),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          child: Text(
            mensagem,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 17),
          ),
        ),
      ),
    );
  }
}
