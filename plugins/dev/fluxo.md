# Fluxo de desenvolvimento com IA

Fonte única do fluxo do harness `dev`. A skill `/dev:0-learn` ensina a partir deste arquivo.
Versão mínima do Claude Code: **2.1.283** (auto mode como padrão).

Nada do harness entra no repositório do projeto. Cada atividade tem a própria pasta, e cada repositório tem um
perfil:

```
~/.session_context/
├── _projetos/<repositório>.md     perfil do projeto: portões, branch base, ordem, tela, regras, glossário, ADRs que valem
└── <assunto>-<id>/                pasta da atividade
    ├── INDEX.md                   estado e próximo passo
    ├── spec.md                    objetivo, decisões, critérios de aceite, plano aprovado
    ├── adr/   diagramas/   prints/   artifacts/
    └── handoff.md
```

## Antes de começar uma atividade

1. Atualize a branch base e abra a branch da atividade a partir dela.
2. Abra uma sessão nova do Claude Code no repositório.
3. A abertura (hook de início de sessão) acha a atividade, cria a pasta se faltar, pede acesso a
   `~/.session_context`, lê o `INDEX.md` e o perfil do projeto. A ideia pode começar a ser discutida antes do
   passo 1: as notas já vão para a pasta.

## As 4 etapas

```
/dev:1-spec ─▶ /dev:2-plan ─▶ /dev:3-build ─▶ /dev:4-review ─▶ PR/MR
```

| Etapa | Skill | Entra | O que acontece | Sai | Quem aprova |
|---|---|---|---|---|---|
| Entender | `/dev:1-spec` | a atividade | a IA entrevista você em rodadas e repete o objetivo com as palavras dela; você responde com as suas | `spec.md` na pasta da atividade: decisões, critérios de aceite, estimativa | você confirma o objetivo |
| Planejar | `/dev:2-plan` | a spec com critérios de aceite | modo de plano: a IA lê e não edita; propõe os arquivos na ordem de implementação do perfil, as fatias (um critério = um teste e um pedaço de código), o que não toca, os riscos e os comandos de prova | seção "Plan" na spec | **você aprova** |
| Construir | `/dev:3-build` | o plano aprovado | se o projeto tem tela, a tela com dados falsos para você validar; depois teste vermelho → código → verde, uma fatia por vez | código e testes verdes | os portões do perfil |
| Entregar | `/dev:4-review` | portões verdes | revisão contra a spec (o que faltou, o que sobrou), agente revisor com as regras do perfil, **você explica o diff com as suas palavras**; só libera a entrega se tudo passar | corpo do PR/MR em `artifacts/pr-body.md` | você abre o PR/MR |

Tarefa pequena (cabe numa frase): o `/dev:1-spec` grava uma spec de poucas linhas e dispensa o plano.

Tarefa que cria, altera ou remove uma regra de negócio: o `/dev:1-spec` também cria ou altera os modelos de
domínio em `diagramas/` da atividade e os lista na spec; o `/dev:2-plan` não roda com o campo
"Modelos de domínio" vazio.

Cada etapa confere a anterior antes de começar: sem spec com critérios de aceite, o `/dev:2-plan` não roda;
sem plano, o `/dev:3-build` não roda.

## Durante: regras de parada

- **2 falhas seguidas no mesmo portão**: escreva a suposição que as duas tentativas compartilham e use
  `/dev:diagnosing-bugs` para provar a causa antes de corrigir.
- **3 falhas**: pare.
- A IA errou do mesmo jeito duas vezes: o erro vira regra no perfil do projeto, ou uma melhoria do harness
  (`/dev:retro`).

## Durante: skills de apoio

| Situação | Skill | Entra | Sai | Etapa |
|---|---|---|---|---|
| Não entendi o que a IA disse | `/dev:wait-what` | a última resposta | a mesma ideia em português simples, com os termos do glossário | qualquer |
| Não entendi o código | `/dev:how` | a parte do código | explicação de como funciona | qualquer |
| A resposta está com outra pessoa | `/dev:to-questionnaire` | a dúvida | `<slug>-perguntas.md` na pasta da atividade para a pessoa responder | 1 |
| A dúvida é visual | `/dev:prototype` | a dúvida de tela | variações da tela, descartáveis | 1 e 2 |
| Um teste ou bug resiste | `/dev:diagnosing-bugs` | o erro | um comando que reproduz, hipóteses, causa provada | 3 |
| A atividade vai atravessar sessões | `/dev:handoff` | a sessão atual | `handoff.md` na pasta da atividade | qualquer |
| Falta base num assunto | `/dev:teach` | o tema | lições em `~/.session_context/teach-<tema>/` | fora da atividade |
| Atacar uma decisão antes de fechar | `/dev:counter-argument` | a decisão e os critérios | críticas com evidência | 1 e 2 |
| Ver o que uma mudança quebra fora do diff | `/dev:blast-radius` | o diff | o fato que garante a mudança, provado rodando código | 4 |

Outras: `/dev:retro` (melhorar o harness depois de uma sessão), `/dev:research` (fontes primárias antes de
um ADR), `/dev:interrogate` (vários modelos revisam um diff), `/dev:improve-codebase-architecture` (revisão
periódica), `/dev:wizard` (roteiro de passos manuais).

## Depois

1. Abra o PR/MR com o corpo de `artifacts/pr-body.md`.
2. Ajustes de código voltam ao `/dev:3-build`; ajustes de explicação ou de spec, ao `/dev:4-review`.
