# Exemple : Migration cross-outils

> Cet exemple montre comment porter une configuration Copilot vers Cursor
> et Claude Code.

---

## Scenario

Vous avez un projet configure pour GitHub Copilot dans VS Code et vous
voulez supporter egalement Cursor et Claude Code.

## Fichiers source (Copilot)

### `.github/copilot-instructions.md`

```markdown
# Mon Projet — Instructions globales

## Conventions

- TypeScript strict, ESM only
- Tests avec Vitest
- Commits conventionnels (feat:, fix:, docs:)

## Securite

- Pas de secrets en clair
- Sanitiser les entrees
```

### `.github/instructions/typescript.instructions.md`

```yaml
---
applyTo: "**/*.ts"
---
# Instructions TypeScript
- strict: true
- Pas de any
- Interfaces pour les objets
```

### `.vscode/mcp.json`

```jsonc
{
  "servers": {
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"],
    },
  },
}
```

## Migration vers Cursor

### `.cursor/rules/global.mdc`

```markdown
---
description: "Instructions globales du projet"
globs: []
---

# Mon Projet — Instructions globales

## Conventions

- TypeScript strict, ESM only
- Tests avec Vitest
- Commits conventionnels (feat:, fix:, docs:)

## Securite

- Pas de secrets en clair
- Sanitiser les entrees
```

### `.cursor/rules/typescript.mdc`

```markdown
---
description: "Regles TypeScript"
globs: ["**/*.ts"]
---

# Instructions TypeScript

- strict: true
- Pas de any
- Interfaces pour les objets
```

### `.cursor/mcp.json`

```jsonc
// Copie identique de .vscode/mcp.json
{
  "servers": {
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"],
    },
  },
}
```

## Migration vers Claude Code

### `CLAUDE.md`

```markdown
# Mon Projet — Instructions

## Conventions

- TypeScript strict, ESM only
- Tests avec Vitest
- Commits conventionnels (feat:, fix:, docs:)

## Securite

- Pas de secrets en clair
- Sanitiser les entrees

## TypeScript

- strict: true
- Pas de any
- Interfaces pour les objets
```

Note : Claude Code utilise un seul fichier `CLAUDE.md` qui fusionne les
instructions globales et les instructions par langage.

### `.mcp.json`

```jsonc
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"],
    },
  },
}
```

Note : Le format MCP de Claude Code utilise `mcpServers` (pas `servers`)
et n'a pas de champ `type` (stdio est implicite).

## Structure finale multi-outils

```
my-project/
├── .github/
│   ├── copilot-instructions.md    # Copilot
│   └── instructions/
│       └── typescript.instructions.md
├── .cursor/
│   ├── rules/
│   │   ├── global.mdc             # Cursor
│   │   └── typescript.mdc
│   └── mcp.json
├── .vscode/
│   └── mcp.json                   # Copilot
├── CLAUDE.md                      # Claude Code
└── .mcp.json                      # Claude Code
```

Chaque outil ignore les fichiers des autres. Le contenu est reutilise,
seul le conteneur change.

## Checklist de migration

- [ ] Instructions globales portees
- [ ] Instructions par langage portees
- [ ] MCP servers configures
- [ ] Skills copiees (si applicable)
- [ ] Teste dans l'outil cible
- [ ] Liens Markdown ajustes

## References

- [Guide cross-tool](../../docs/14-cross-tool-compat.md)
- [Skill cross-tool-porter](../../.github/skills/cross-tool-porter/SKILL.md)
