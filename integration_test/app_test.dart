import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'casos/t01_regex_valor.dart';
import 'casos/t02_faixas.dart';
import 'casos/t03_formulario_completo.dart';
import 'casos/t04_campos_dependentes.dart';
import 'casos/t05_upload.dart';
import 'casos/t06_filtros.dart';
import 'casos/t07_conectividade.dart';
import 'casos/t08_fallback_cache.dart';
import 'casos/t09_fallback_local.dart';
import 'casos/t10_confirmacoes.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('T01 Regex do valor', t01RegexValor);
  testWidgets('T02 Faixas', t02Faixas);
  testWidgets('T03 Formulário completo', t03FormularioCompleto);
  testWidgets('T04 Campos dependentes', t04CamposDependentes);
  testWidgets('T05 Upload', t05Upload);
  testWidgets('T06 Filtros', t06Filtros);
  testWidgets('T07 Conectividade', t07Conectividade);
  testWidgets('T08 Fallback para cache', t08FallbackCache);
  testWidgets('T09 Fallback local', t09FallbackLocal);
  testWidgets('T10 Confirmações', t10Confirmacoes);
}
