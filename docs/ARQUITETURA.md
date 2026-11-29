# Arquitetura do Sistema Precificador

Guia de como o código está organizado e dos padrões a seguir ao mexer nele.

## Visão geral

```
lib/
├── main.dart                  inicialização (locale pt-BR + ProviderScope)
├── app.dart                   MaterialApp.router com tema e rotas
├── core/                      tudo que é compartilhado entre funcionalidades
│   ├── brand/marca.dart       símbolo SVG + LogoMarca (app e PDF usam a mesma fonte)
│   ├── config/app_config.dart nome do app, banco, limites (ex.: máx. parcelas)
│   ├── database/              AppDatabase (drift/SQLite): junta as tabelas, migrações
│   ├── di/providers.dart      banco, sincronização e relógio injetáveis
│   ├── errors/                AppException (erro com mensagem para o usuário)
│   ├── router/                rotas (go_router) e constantes de caminho
│   ├── sync/                  contrato de sincronização (Fase 5)
│   ├── theme/                 cores, fontes e tema da marca
│   ├── utils/                 formatação pt-BR e validadores
│   └── widgets/               componentes comuns e o menu adaptativo
└── features/                  uma pasta por funcionalidade
    └── <funcionalidade>/
        ├── domain/            entidades e regras (Dart puro) + interface do repositório
        ├── data/              tabelas drift + implementação do repositório
        ├── presentation/      telas, diálogos e widgets da funcionalidade
        └── <nome>_providers.dart   liga repositório e dados às telas (Riverpod)
```

### As funcionalidades

| Pasta | O que faz | Fase | Situação |
| --- | --- | --- | --- |
| `orcamentos` | Orçamento por m², paredes, desconto, PDF | 1 | Pronta |
| `clientes` | Cadastro de clientes | 1 | Pronta |
| `servicos` | Tabela de preços por m² | 1 | Pronta |
| `configuracoes` | Dados do prestador, logo, assinatura, menu Ajustes | 1 | Pronta |
| `pagamentos` | Parcelas e custos | 2 | Base: gerar parcelas e marcar recebido |
| `painel` | Indicadores e financeiro do mês | 3 | Base: indicadores prontos, faltam gráficos |
| `agenda` | Compromissos | 4 | Base: lista e cadastro, faltam calendário e lembretes |
| `core/sync` | Sincronização entre aparelhos | 5 | Contrato pronto, sem implementação |

## As camadas

```
presentation  ──usa──▶  <nome>_providers  ──usa──▶  domain (interfaces)
                                │
                                └──cria──▶  data (implementação drift)
```

- **domain**: classes simples (`Cliente`, `Orcamento`, `Pagamento`...) e regras puras
  (`Calculo`, `ResumoMensal`). Não importa Flutter nem drift, então é fácil de testar e
  vai servir igual na sincronização.
- **data**: tabelas drift e repositórios. As tabelas usam `@UseRowClass`, então o banco
  devolve direto as classes do domain, sem conversores.
- **presentation**: telas `ConsumerWidget`/`ConsumerStatefulWidget`. Leem dados com
  `ref.watch(<x>Provider)` e gravam com `ref.read(<x>RepositoryProvider).salvar(...)`.
  As listas atualizam sozinhas porque os providers observam o banco (streams).

## Padrões

**Nomes**
- Código em português, como o negócio (`Orcamento`, `salvar`, `observarTodos`).
- Arquivos em `snake_case`. Telas terminam em `_page.dart`, diálogos em `_dialog.dart`.
- Repositório: interface `XRepository` no domain, implementação `XRepositoryDrift` no data.
- Providers: `xRepositoryProvider` (acesso) e `xProvider` (dados para a tela).

**Entidades**
- `id == 0` significa "ainda não salvo". O repositório decide entre inserir e atualizar.
- Rótulos para a tela ficam no próprio enum (`StatusOrcamento.fechado.rotulo`).

**Telas**
- Use os componentes de `core/widgets`: `ListaCentral`, `AsyncView`, `EstadoVazio`,
  `TituloSecao`, `Etiqueta`, `confirmar`, `avisar`, `executarComAviso`.
- Cores só de `AppColors`, fontes só de `AppFonts`, textos de valores só de `Formatos`.
- Navegue com as constantes de `Rotas` (`context.push(Rotas.orcamento(id))`).
- Erros de regra de negócio: o repositório lança `AppException('mensagem')` e a tela usa
  `executarComAviso` para mostrar.

**Dinheiro e medidas**
- Todo cálculo passa por `Calculo` e arredonda com `Numeros.centavos`.
- Entrada de números sempre por `Numeros.ler` (aceita "12,5", "12.5" e "1.234,56").

## Receitas

### Adicionar uma funcionalidade nova
1. Crie `lib/features/<nome>/{domain,data,presentation}`.
2. `domain/`: a entidade e a interface do repositório.
3. `data/`: a tabela (`@UseRowClass(Entidade)`) e o repositório drift.
4. Registre a tabela em `core/database/app_database.dart` e aumente `schemaVersion`
   com o passo de migração (veja abaixo).
5. `<nome>_providers.dart`: o provider do repositório e os dos dados.
6. `presentation/`: as telas. Adicione a rota em `core/router/`.
7. Testes em `test/features/<nome>/`.

### Mudar uma tabela (migração)
1. Altere a tabela e a entidade.
2. Em `AppDatabase`, aumente `schemaVersion` e escreva o passo em `onUpgrade`:
   ```dart
   onUpgrade: (m, de, para) async {
     if (de < 2) await m.addColumn(clientes, clientes.email);
   },
   ```
3. Rode `dart run build_runner build`.

### Trocar a marca ou as cores
- Cores: `core/theme/app_colors.dart`. Símbolo: `simboloSvg` em `core/brand/marca.dart`.
- Fontes: arquivos em `assets/fonts/` e registro no `pubspec.yaml`.

### Ligar a sincronização (Fase 5)
Implemente `SyncService` (ex.: com Supabase) e troque `SyncDesativado` em
`core/di/providers.dart`. As telas não precisam mudar.

## Testes

| Arquivo | Cobre |
| --- | --- |
| `test/features/orcamentos/calculo_test.dart` | m², paredes, desconto, parcelas |
| `test/features/painel/resumo_mensal_test.dart` | indicadores e financeiro do mês |
| `test/features/repositorios_test.dart` | banco: catálogo, orçamentos, pagamentos, agenda, PDF |
| `test/core/formatos_test.dart` | formatação pt-BR e validadores |
| `test/app_fluxo_test.dart` | fluxo completo pela interface |

`test/helpers.dart` cria banco em memória e carrega as fontes do PDF.
