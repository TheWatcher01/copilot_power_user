# AGENTS.md — Instructions cross-agent

> Ce fichier est détecté automatiquement par VS Code Copilot (et reconnu par
> d'autres outils agentic comme Claude Code). Il fournit des instructions
> communes à tous les agents travaillant dans ce workspace.

---

## Identité du projet

Ce workspace est l'**encyclopédie Copilot Power User** — une université de
l'agentic coding. Chaque fichier de configuration (`.agent.md`, `.prompt.md`,
`.instructions.md`, `SKILL.md`) est à la fois un artefact fonctionnel ET un
exemple documenté des bonnes pratiques.

## Règles pour tous les agents

### Langue

- Documentation narrative : **Français**
- Code, configs, frontmatter YAML, noms de variables : **Anglais**
- Messages de commit : **Anglais**, format conventionnel (`feat:`, `fix:`,
  `docs:`, `chore:`)

### Structure

- Respecter l'arborescence définie dans
  [COPILOT-FILES-INDEX.md](COPILOT-FILES-INDEX.md)
- Un fichier par responsabilité — ne pas créer de fichiers monolithiques
- Liens croisés Markdown (chemins relatifs) plutôt que duplication de contenu

### Qualité

- Chaque fichier produit doit être syntaxiquement valide et chargeable par
  Copilot sans erreur (vérifiable via Diagnostics)
- Le frontmatter YAML doit respecter exactement les champs documentés dans
  [COPILOT-FILES-INDEX.md](COPILOT-FILES-INDEX.md)
- Pas d'emojis dans les documents (exception : `README.md`)

### Sécurité

- Ne jamais exposer de secrets, tokens ou clés API en clair
- Utiliser `${input:variableName}` pour les valeurs sensibles dans les configs
- Valider les dépendances avant de les ajouter

### Mémoire

- Lire les fichiers `lessons/` au début de chaque session
- Après un verdict PASS de l'agent critique, proposer une leçon au format
  standardisé — l'humain doit valider avant l'écriture dans `lessons/`

## Workflow standard

La chaîne d'agents suit ce pipeline :

```
Planner → Implementer → Reviewer → Critic → (IMPROVE → Implementer | PASS → Lessons)
```

Chaque transition (handoff) requiert une validation humaine (`send: false`).

## Portabilité

Ce fichier est compatible avec :
- **VS Code Copilot** : détecté automatiquement comme `AGENTS.md`
- **Claude Code** : reconnu comme équivalent de `CLAUDE.md`
- **Cursor / Windsurf** : le contenu Markdown est portable, adapter le fichier
  cible selon l'outil (`.cursor/rules/`, `.windsurfrules`)
