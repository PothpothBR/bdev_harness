# Perfil do projeto: <repositório>

<!-- Um arquivo por repositório, em ~/.session_context/_projetos/<repositório>.md. Vale para todas as
atividades do repositório e não entra nele. Lido pela abertura do harness dev e pelas skills do fluxo. -->

## Portões
Os comandos que provam que a mudança está pronta. O `/dev:3-build` e o `/dev:4-review` rodam todos.

| Portão | Comando |
|---|---|
| Lint | `<comando>` |
| Tipos | `<comando>` |
| Testes | `<comando>` |
| Build | `<comando>` |

## Branch base
`<branch>`

## Ordem de implementação
A ordem em que o `/dev:2-plan` lista os arquivos e o `/dev:3-build` constrói as fatias.

## Tem tela?
<sim / não>. Com tela, o `/dev:3-build` faz as telas com dados falsos primeiro e o `/dev:4-review` pede o uso
da tela com print.

## Regras
As regras de arquitetura que o agente `dev:revisor` confere, uma por linha, com a fonte de cada uma.

-

## Glossário

Termos do projeto. Use exatamente estes nomes no código, nas specs e nas conversas com a IA.

| Termo | Definição |
|---|---|
| **<Termo>** | <o que é, em uma ou duas frases>. _Evitar_: <outros nomes para o mesmo conceito> |

## ADRs que ainda valem
ADRs de atividades passadas que continuam valendo, com o caminho de cada um. Os ADRs ficam na pasta `adr/`
da atividade que os criou.

-
