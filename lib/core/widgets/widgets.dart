import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import '../errors/app_exception.dart';
import '../theme/app_colors.dart';

/// Conteúdo rolável com largura máxima, para não esticar no desktop.
class ListaCentral extends StatelessWidget {
  const ListaCentral({super.key, required this.children, this.padding});

  final List<Widget> children;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppConfig.larguraMaxConteudo),
        child: ListView(padding: padding ?? const EdgeInsets.fromLTRB(12, 12, 12, 96), children: children),
      ),
    );
  }
}

/// Mensagem para listas vazias.
class EstadoVazio extends StatelessWidget {
  const EstadoVazio({super.key, required this.icone, required this.texto});

  final IconData icone;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 64, color: Colors.black26),
            const SizedBox(height: 12),
            Text(texto, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

/// Título de seção dentro de formulários e listas.
class TituloSecao extends StatelessWidget {
  const TituloSecao(this.texto, {super.key});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
      child: Text(texto, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

/// Mostra carregando / erro / dados de um [AsyncValue] de forma padronizada.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({super.key, required this.valor, required this.dados});

  final AsyncValue<T> valor;
  final Widget Function(T dados) dados;

  @override
  Widget build(BuildContext context) {
    return valor.when(
      data: dados,
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Erro ao carregar: $e', textAlign: TextAlign.center),
        ),
      ),
    );
  }
}

/// Diálogo de confirmação. Retorna true se o usuário confirmou.
Future<bool> confirmar(BuildContext context, String titulo, String mensagem) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(titulo),
      content: Text(mensagem),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Confirmar')),
      ],
    ),
  );
  return r ?? false;
}

/// Mostra uma mensagem curta na parte de baixo da tela.
void avisar(BuildContext context, String mensagem) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensagem)));
}

/// Executa [acao] e mostra a mensagem de [AppException] se ela falhar.
Future<bool> executarComAviso(BuildContext context, Future<void> Function() acao) async {
  try {
    await acao();
    return true;
  } on AppException catch (e) {
    if (context.mounted) avisar(context, e.mensagem);
    return false;
  }
}

/// Etiqueta colorida (status, categorias).
class Etiqueta extends StatelessWidget {
  const Etiqueta(this.texto, {super.key, required this.fundo, this.cor = AppColors.preto});

  final String texto;
  final Color fundo;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(color: fundo, borderRadius: BorderRadius.circular(10)),
      child: Text(
        texto,
        style: TextStyle(color: cor, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
