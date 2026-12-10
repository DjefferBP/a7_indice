import 'package:flutter/widgets.dart';

import 'app_estado.dart';

class Escopo extends InheritedNotifier<AppEstado> {
  const Escopo({super.key, required AppEstado estado, required super.child})
    : super(notifier: estado);

  static AppEstado observar(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Escopo>()!.notifier!;

  static AppEstado ler(BuildContext context) =>
      context.getInheritedWidgetOfExactType<Escopo>()!.notifier!;
}
