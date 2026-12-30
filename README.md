# bdev_harness

Catálogo local `bdev` com o plugin `dev` do Claude Code: o fluxo `/dev:1-spec` a `/dev:4-review` para
projetos que não recebem specs, ADRs nem arquivos de harness. O fluxo está em
[`plugins/dev/fluxo.md`](plugins/dev/fluxo.md).

- **O harness não muda por atividade.** Ele mora aqui.
- **Os artefatos de cada atividade** moram em `~/.session_context/<assunto>-<id>/`.
- **O que vale para um repositório inteiro** mora no perfil `~/.session_context/_projetos/<repositório>.md`.

## Instalar

Precisa do `jq` (macOS: `brew install jq`). Sem ele, o plugin bloqueia toda leitura de arquivo e todo comando
de terminal.

### Claude Code

```bash
claude plugin marketplace add PothpothBR/bdev_harness
```

```bash
claude plugin install dev@bdev
```

Num projeto que tem o próprio fluxo e a própria pasta de sessão, desligue o plugin só ali,
de dentro do projeto:

```bash
claude plugin disable dev@bdev -s local
```

Para começar, abra uma sessão nova e digite `/dev:0-learn`.

### Codex

```bash
codex plugin marketplace add PothpothBR/bdev_harness
```

```bash
codex plugin add dev@bdev
```

Abra uma sessão nova, digite `/hooks` e aprove os dois scripts do plugin; sem isso, eles não rodam. Para começar,
digite `$dev:0-learn`. No Codex, as skills são chamadas com `$`: onde estiver `/dev:1-spec`, use `$dev:1-spec`.

## Atualizar

Depois de mudar o plugin, suba a `version` em `plugins/dev/.claude-plugin/plugin.json` e rode:

```bash
claude plugin marketplace update bdev
```

```bash
claude plugin update dev@bdev
```

## O que tem

| Peça | Onde |
|---|---|
| Fluxo | `plugins/dev/fluxo.md` |
| Skills (22) | `plugins/dev/skills/` |
| Agente revisor | `plugins/dev/agents/revisor.md` |
| Abertura da sessão | `plugins/dev/hooks/abertura.sh` |
| Bloqueio de `.env`, chaves e `--no-verify` | `plugins/dev/hooks/bloqueio.sh` |
| Modelos de spec, PR/MR, INDEX e perfil | `plugins/dev/modelos/` |
| Avisos de licença | `plugins/dev/THIRD_PARTY_NOTICES.md` |
