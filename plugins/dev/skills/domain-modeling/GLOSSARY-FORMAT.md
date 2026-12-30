# Glossary Format

## Structure

Each project has one glossary: the "Glossário" section of its project profile (`~/.session_context/_projetos/<repositório>.md`), in Brazilian Portuguese, as a table.

```md
## Glossário

Termos do projeto. Use exatamente estes nomes no código, nas specs e nas conversas com a IA.

| Termo | Definição |
|---|---|
| **<Termo>** | <o que é, em uma ou duas frases>. _Evitar_: <outros nomes para o mesmo conceito> |
```

## Rules

- **Write each term and definition in Brazilian Portuguese**, like the rest of the table.
- **Be opinionated.** When multiple words exist for the same concept, pick the best one and end its definition with `_Evitar_:` and the other words.
- **Keep definitions tight.** One or two sentences max. Define what it IS, not what it does.
- **Only include terms specific to this project's context.** General programming concepts (timeouts, error types, utility patterns) don't belong even if the project uses them extensively. Before adding a term, ask: is this a concept unique to this context, or a general programming concept? Only the former belongs.
- **Add a row in the table**; keep the existing order and columns.
