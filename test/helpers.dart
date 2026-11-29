import 'dart:io';

import 'package:drift/drift.dart' show DatabaseConnection, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:sistema_precificador/core/database/app_database.dart';
import 'package:sistema_precificador/features/orcamentos/pdf/nota_pdf.dart';

/// Banco SQLite em memória, novo a cada teste.
AppDatabase criarBancoTeste() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
}

/// Formatação pt-BR, como no app.
Future<void> prepararLocale() async {
  Intl.defaultLocale = 'pt_BR';
  await initializeDateFormatting('pt_BR');
}

/// Fontes do PDF lidas direto dos arquivos (sem o asset bundle do Flutter).
FontesPdf fontesPdfTeste() {
  pw.Font ttf(String f) => pw.Font.ttf(File('assets/fonts/$f').readAsBytesSync().buffer.asByteData());
  return FontesPdf(
    texto: ttf('Inter-Regular.ttf'),
    negrito: ttf('Inter-Bold.ttf'),
    marca: ttf('ArchivoBlack-Regular.ttf'),
  );
}
