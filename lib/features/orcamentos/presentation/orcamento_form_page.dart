import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_config.dart';
import '../../../core/router/rotas.dart';
import '../../../core/utils/formatos.dart';
import '../../../core/utils/validadores.dart';
import '../../../core/widgets/widgets.dart';
import '../../clientes/clientes_providers.dart';
import '../../clientes/presentation/cliente_form_dialog.dart';
import '../../servicos/domain/servico.dart';
import '../../servicos/servicos_providers.dart';
import '../domain/calculo.dart';
import '../domain/orcamento.dart';
import '../orcamentos_providers.dart';
import 'widgets/barra_total.dart';
import 'widgets/paredes_dialog.dart';

/// Linha de serviço em edição. O preço por m² fica congelado no orçamento.
class _ItemEdicao {
  _ItemEdicao({this.servicoId, required this.nome, required this.precoM2, double metragem = 0})
    : metragem = TextEditingController(text: metragem == 0 ? '' : Numeros.paraCampo(metragem));

  final int? servicoId;
  final String nome;
  final double precoM2;
  final TextEditingController metragem;

  double get m2 => Numeros.ler(metragem.text) ?? 0;

  ItemOrcamento paraItem() => ItemOrcamento(servicoId: servicoId, nomeServico: nome, metragem: m2, precoM2: precoM2);
}

/// Criação e edição de orçamento (RF02).
class OrcamentoFormPage extends ConsumerStatefulWidget {
  const OrcamentoFormPage({super.key, this.orcamentoId});

  final int? orcamentoId;

  @override
  ConsumerState<OrcamentoFormPage> createState() => _OrcamentoFormPageState();
}

class _OrcamentoFormPageState extends ConsumerState<OrcamentoFormPage> {
  final _form = GlobalKey<FormState>();
  final _local = TextEditingController();
  final _prazoPagamento = TextEditingController();
  final _desconto = TextEditingController();
  final _obs = TextEditingController();
  final List<_ItemEdicao> _itens = [];

  Orcamento? _original;
  int? _clienteId;
  DateTime? _prazoConclusao;
  var _forma = FormaPagamento.pix;
  var _parcelas = 1;
  var _percentual = false;
  var _status = StatusOrcamento.enviado;
  var _carregando = true;

  bool get _novo => widget.orcamentoId == null;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    if (!_novo) {
      final oc = await ref.read(orcamentosRepositoryProvider).buscar(widget.orcamentoId!);
      final o = oc.orcamento;
      _original = o;
      _clienteId = o.clienteId;
      _local.text = o.local;
      _prazoPagamento.text = o.prazoPagamento;
      _desconto.text = o.desconto == 0 ? '' : Numeros.paraCampo(o.desconto);
      _obs.text = o.observacoes;
      _prazoConclusao = o.prazoConclusao;
      _forma = o.formaPagamento;
      _parcelas = o.parcelas;
      _percentual = o.descontoPercentual;
      _status = o.status;
      _itens.addAll(
        oc.itens.map(
          (i) => _ItemEdicao(servicoId: i.servicoId, nome: i.nomeServico, precoM2: i.precoM2, metragem: i.metragem),
        ),
      );
    }
    if (mounted) setState(() => _carregando = false);
  }

  @override
  void dispose() {
    for (final c in [_local, _prazoPagamento, _desconto, _obs]) {
      c.dispose();
    }
    for (final i in _itens) {
      i.metragem.dispose();
    }
    super.dispose();
  }

  ResumoValores get _totais => Calculo.totais(
    _itens.map((i) => (metragem: i.m2, precoM2: i.precoM2)),
    desconto: Numeros.ler(_desconto.text) ?? 0,
    percentual: _percentual,
  );

  /// Valida e salva. Retorna o id, ou null se algo impediu.
  Future<int?> _salvar() async {
    if (!_form.currentState!.validate()) return null;
    if (_itens.isEmpty) {
      avisar(context, 'Adicione pelo menos um serviço.');
      return null;
    }
    final semPreco = _itens.where((i) => i.precoM2 <= 0).map((i) => i.nome);
    if (semPreco.isNotEmpty) {
      avisar(context, 'Defina o preço por m² na Tabela de Preços: ${semPreco.join(', ')}.');
      return null;
    }
    final orcamento = Orcamento(
      id: widget.orcamentoId ?? 0,
      clienteId: _clienteId!,
      criadoEm: _original?.criadoEm,
      local: _local.text,
      prazoConclusao: _prazoConclusao,
      prazoPagamento: _prazoPagamento.text,
      formaPagamento: _forma,
      parcelas: _parcelas,
      desconto: Numeros.ler(_desconto.text) ?? 0,
      descontoPercentual: _percentual,
      status: _status,
      observacoes: _obs.text,
    );
    return ref.read(orcamentosRepositoryProvider).salvar(orcamento, [for (final i in _itens) i.paraItem()]);
  }

  Future<void> _adicionarServico(List<Servico> servicos) async {
    final s = await showDialog<Servico>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Adicionar serviço'),
        children: [
          for (final cat in CategoriaServico.values) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text(cat.rotulo, style: Theme.of(ctx).textTheme.labelLarge),
            ),
            for (final s in servicos.where((s) => s.categoria == cat))
              SimpleDialogOption(
                onPressed: () => Navigator.pop(ctx, s),
                child: Row(
                  children: [
                    Expanded(child: Text(s.nome)),
                    Text(s.temPreco ? '${Formatos.moeda(s.precoM2)}/m²' : 'sem preço'),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
    if (s != null) setState(() => _itens.add(_ItemEdicao(servicoId: s.id, nome: s.nome, precoM2: s.precoM2)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_novo ? 'Novo orçamento' : 'Nº ${Formatos.numeroDocumento(widget.orcamentoId!)}'),
        actions: [
          if (!_novo)
            IconButton(
              tooltip: 'Pagamentos',
              onPressed: () => context.push(Rotas.pagamentos(widget.orcamentoId!)),
              icon: const Icon(Icons.payments_outlined),
            ),
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            onPressed: () async {
              if (await _salvar() != null && context.mounted) context.pop();
            },
            icon: const Icon(Icons.save),
            label: const Text('Salvar'),
          ),
        ],
      ),
      bottomNavigationBar: _carregando
          ? null
          : BarraTotal(
              totais: _totais,
              onGerarPdf: () async {
                final id = await _salvar();
                if (id != null && context.mounted) context.pushReplacement(Rotas.pdf(id));
              },
            ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _form,
              onChanged: () => setState(() {}),
              child: ListaCentral(
                padding: const EdgeInsets.all(12),
                children: [
                  const TituloSecao('Cliente'),
                  _campoCliente(),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _local,
                    decoration: const InputDecoration(
                      labelText: 'Local do serviço',
                      helperText: 'Se vazio, usa o endereço do cliente',
                    ),
                  ),
                  const TituloSecao('Serviços'),
                  ..._itens.map(_linhaItem),
                  OutlinedButton.icon(
                    onPressed: switch (ref.watch(servicosAtivosProvider)) {
                      AsyncData(value: final servicos) => () => _adicionarServico(servicos),
                      _ => null,
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar serviço'),
                  ),
                  const TituloSecao('Desconto (opcional)'),
                  _campoDesconto(),
                  const TituloSecao('Prazos e pagamento'),
                  _campoPrazoConclusao(),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _prazoPagamento,
                    decoration: const InputDecoration(
                      labelText: 'Prazo de pagamento',
                      hintText: 'Ex.: 50% na entrada e 50% na conclusão',
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._camposPagamento(),
                  if (!_novo) ...[
                    const TituloSecao('Status do trabalho'),
                    DropdownButtonFormField<StatusOrcamento>(
                      initialValue: _status,
                      items: [
                        for (final s in StatusOrcamento.values) DropdownMenuItem(value: s, child: Text(s.rotulo)),
                      ],
                      onChanged: (s) => setState(() => _status = s!),
                    ),
                  ],
                  const TituloSecao('Observações'),
                  TextFormField(controller: _obs, maxLines: 3),
                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }

  Widget _campoCliente() {
    final clientes = ref.watch(clientesProvider).value ?? const [];
    final valido = clientes.any((c) => c.id == _clienteId);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: DropdownButtonFormField<int>(
            key: ValueKey('cliente-$_clienteId-${clientes.length}'),
            initialValue: valido ? _clienteId : null,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Cliente *'),
            items: [for (final c in clientes) DropdownMenuItem(value: c.id, child: Text(c.nome))],
            validator: (v) => v == null ? 'Escolha o cliente' : null,
            onChanged: (v) => setState(() => _clienteId = v),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          tooltip: 'Novo cliente',
          style: IconButton.styleFrom(minimumSize: const Size(56, 56)),
          onPressed: () async {
            final id = await abrirFormCliente(context);
            if (id != null) setState(() => _clienteId = id);
          },
          icon: const Icon(Icons.person_add),
        ),
      ],
    );
  }

  Widget _campoDesconto() {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: _desconto,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Desconto',
              prefixText: _percentual ? null : r'R$ ',
              suffixText: _percentual ? '%' : null,
            ),
            validator: (v) => Validadores.numeroOpcional(v, maximo: _percentual ? 100 : null),
          ),
        ),
        const SizedBox(width: 12),
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text(r'R$')),
            ButtonSegment(value: true, label: Text('%')),
          ],
          selected: {_percentual},
          onSelectionChanged: (s) => setState(() => _percentual = s.first),
        ),
      ],
    );
  }

  List<Widget> _camposPagamento() {
    final parcelas = Calculo.parcelas;
    return [
      DropdownButtonFormField<FormaPagamento>(
        initialValue: _forma,
        decoration: const InputDecoration(labelText: 'Forma de pagamento'),
        items: [for (final f in FormaPagamento.values) DropdownMenuItem(value: f, child: Text(f.rotulo))],
        onChanged: (f) => setState(() => _forma = f!),
      ),
      if (_forma == FormaPagamento.cartaoCredito) ...[
        const SizedBox(height: 12),
        DropdownButtonFormField<int>(
          initialValue: _parcelas,
          decoration: const InputDecoration(labelText: 'Parcelas'),
          items: [
            for (var n = 1; n <= AppConfig.maxParcelasCartao; n++)
              DropdownMenuItem(
                value: n,
                child: Text(n == 1 ? 'À vista' : '${n}x de ${Formatos.moeda(parcelas(_totais.total, n).first)}'),
              ),
          ],
          onChanged: (n) => setState(() => _parcelas = n!),
        ),
      ],
    ];
  }

  Widget _campoPrazoConclusao() {
    return InkWell(
      onTap: () async {
        final hoje = DateTime.now();
        final d = await showDatePicker(
          context: context,
          initialDate: _prazoConclusao ?? hoje.add(const Duration(days: 7)),
          firstDate: DateTime(hoje.year - 1),
          lastDate: DateTime(hoje.year + 3),
        );
        if (d != null) setState(() => _prazoConclusao = d);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Prazo de conclusão do serviço',
          suffixIcon: _prazoConclusao == null
              ? const Icon(Icons.calendar_today)
              : IconButton(
                  tooltip: 'Limpar data',
                  icon: const Icon(Icons.clear),
                  onPressed: () => setState(() => _prazoConclusao = null),
                ),
        ),
        child: Text(_prazoConclusao == null ? 'A combinar' : Formatos.data(_prazoConclusao!)),
      ),
    );
  }

  Widget _linhaItem(_ItemEdicao item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 4, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(item.nome, style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                Text('${Formatos.moeda(item.precoM2)}/m²'),
                IconButton(
                  tooltip: 'Remover',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => setState(() {
                    _itens.remove(item);
                    item.metragem.dispose();
                  }),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: item.metragem,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Metragem', suffixText: 'm²'),
                    validator: (v) => Validadores.numeroPositivo(v, 'Informe a metragem'),
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: TextButton.icon(
                    onPressed: () async {
                      final area = await medirPorParedes(context);
                      if (area != null) setState(() => item.metragem.text = Numeros.paraCampo(area));
                    },
                    icon: const Icon(Icons.straighten),
                    label: const Text('Por paredes'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text('Subtotal: ${Formatos.moeda(Calculo.subtotalItem(item.m2, item.precoM2))}'),
          ],
        ),
      ),
    );
  }
}
