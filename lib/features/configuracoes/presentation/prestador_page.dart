import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/widgets.dart';
import '../configuracoes_providers.dart';
import '../domain/prestador.dart';
import 'widgets/assinatura_dialog.dart';

/// Dados do prestador que aparecem no PDF.
class PrestadorPage extends ConsumerStatefulWidget {
  const PrestadorPage({super.key});

  @override
  ConsumerState<PrestadorPage> createState() => _PrestadorPageState();
}

class _PrestadorPageState extends ConsumerState<PrestadorPage> {
  final _nome = TextEditingController();
  final _documento = TextEditingController();
  final _telefone = TextEditingController();
  final _email = TextEditingController();
  Uint8List? _logo;
  Uint8List? _assinatura;
  var _carregando = true;

  @override
  void initState() {
    super.initState();
    ref.read(prestadorRepositoryProvider).carregar().then((p) {
      if (!mounted) return;
      setState(() {
        _nome.text = p.nomePrestador;
        _documento.text = p.documento;
        _telefone.text = p.telefone;
        _email.text = p.email;
        _logo = p.logo;
        _assinatura = p.assinatura;
        _carregando = false;
      });
    });
  }

  @override
  void dispose() {
    for (final c in [_nome, _documento, _telefone, _email]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _salvar() async {
    await ref
        .read(prestadorRepositoryProvider)
        .salvar(
          Prestador(
            nomePrestador: _nome.text,
            documento: _documento.text,
            telefone: _telefone.text,
            email: _email.text,
            logo: _logo,
            assinatura: _assinatura,
          ),
        );
    ref.invalidate(prestadorProvider);
    if (mounted) avisar(context, 'Dados salvos.');
  }

  Future<Uint8List?> _escolherImagem() async {
    final arquivo = await FilePicker.pickFile(type: FileType.image);
    return arquivo?.readAsBytes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dados do prestador')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'salvar-prestador',
        onPressed: _carregando ? null : _salvar,
        icon: const Icon(Icons.save),
        label: const Text('Salvar'),
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : ListaCentral(
              children: [
                const Text('Estes dados aparecem no cabeçalho e na assinatura do PDF.'),
                const SizedBox(height: 16),
                TextField(
                  controller: _nome,
                  decoration: const InputDecoration(labelText: 'Nome do prestador ou empresa'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _documento,
                  decoration: const InputDecoration(labelText: 'CPF ou CNPJ'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _telefone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Telefone'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'E-mail'),
                ),
                const SizedBox(height: 24),
                _CaixaImagem(
                  titulo: 'Logo personalizada (opcional)',
                  vazio: 'Usando a marca Silva Pinturas',
                  imagem: _logo,
                  onRemover: () => setState(() => _logo = null),
                  acoes: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final b = await _escolherImagem();
                        if (b != null) setState(() => _logo = b);
                      },
                      icon: const Icon(Icons.image),
                      label: const Text('Escolher imagem'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _CaixaImagem(
                  titulo: 'Assinatura do prestador',
                  vazio: 'Nenhuma assinatura',
                  imagem: _assinatura,
                  onRemover: () => setState(() => _assinatura = null),
                  acoes: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final b = await desenharAssinatura(context);
                        if (b != null) setState(() => _assinatura = b);
                      },
                      icon: const Icon(Icons.draw),
                      label: const Text('Desenhar'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final b = await _escolherImagem();
                        if (b != null) setState(() => _assinatura = b);
                      },
                      icon: const Icon(Icons.image),
                      label: const Text('Escolher imagem'),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _CaixaImagem extends StatelessWidget {
  const _CaixaImagem({
    required this.titulo,
    required this.vazio,
    required this.imagem,
    required this.acoes,
    required this.onRemover,
  });

  final String titulo;
  final String vazio;
  final Uint8List? imagem;
  final List<Widget> acoes;
  final VoidCallback onRemover;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Container(
              height: 100,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: imagem == null ? Text(vazio) : Image.memory(imagem!, fit: BoxFit.contain),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ...acoes,
                if (imagem != null) TextButton(onPressed: onRemover, child: const Text('Remover')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
