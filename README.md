# Sistema Precificador · Silva Pinturas

App multiplataforma (Android, iOS, Windows, macOS, Linux) para precificar serviços de
pintura e textura por metro quadrado, gerar a Nota de Detalhamento em PDF e acompanhar
acordos, pagamentos e agenda.

- Escopo: [`docs/SISTEMA_PRECIFICADOR.yml`](docs/SISTEMA_PRECIFICADOR.yml)
- Arquitetura e padrões: [`docs/ARQUITETURA.md`](docs/ARQUITETURA.md)
- Capturas de tela: [`docs/capturas/`](docs/capturas/)

## Fases

| Fase | Conteúdo | Situação |
| --- | --- | --- |
| 1 | Clientes, tabela de preços, orçamento por m², PDF | Pronta |
| 2 | Pagamentos (parcelas) e custos | Base pronta |
| 3 | Painel com indicadores e gráficos | Indicadores prontos, gráficos a fazer |
| 4 | Agenda | Base pronta, calendário e lembretes a fazer |
| 5 | Login, backup e sincronização | Contrato pronto, implementação a fazer |

## Tecnologias

Flutter · Riverpod (estado) · go_router (navegação) · drift/SQLite (banco local) ·
pdf + printing (PDF) · fontes Archivo Black e Inter (OFL, em `assets/fonts/`).

## Como rodar

Pré-requisito: [Flutter](https://docs.flutter.dev/get-started/install) 3.50 ou mais novo.

```bash
flutter pub get
```

```bash
flutter run
```

```bash
flutter test
```

Depois de mudar uma tabela do banco, gere o código de novo:

```bash
dart run build_runner build
```
