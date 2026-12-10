import 'package:material_ui/material_ui.dart';

abstract final class Cores {
  static const marinho = Color(0xFF002A5C);
  static const azulEscuro = Color(0xFF0A4FA3);
  static const azul = Color(0xFF0A63CF);
  static const azulClaro = Color(0xFFE0F2FE);
  static const fundo = Color(0xFFF4F7FC);
  static const borda = Color(0xFFCBD5E1);
  static const texto = Color(0xFF0F172A);
  static const textoSecundario = Color(0xFF475569);
  static const verde = Color(0xFF15803D);
  static const verdeClaro = Color(0xFFDCFCE7);
  static const vermelho = Color(0xFFC81E1E);
  static const vermelhoClaro = Color(0xFFFEE2E2);
  static const ambar = Color(0xFF92400E);
  static const ambarClaro = Color(0xFFFEF3C7);
}

ThemeData criarTema() {
  final formaBotao = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(28),
  );
  const textoBotao = TextStyle(fontSize: 18, fontWeight: FontWeight.w600);
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Cores.azul,
      primary: Cores.azul,
      error: Cores.vermelho,
    ),
    scaffoldBackgroundColor: Cores.fundo,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 18),
      bodyMedium: TextStyle(fontSize: 16),
    ).apply(bodyColor: Cores.texto, displayColor: Cores.texto),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 56),
        shape: formaBotao,
        textStyle: textoBotao,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 56),
        shape: formaBotao,
        textStyle: textoBotao,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(64, 48),
        textStyle: textoBotao.copyWith(fontSize: 16),
      ),
    ),
  );
}
