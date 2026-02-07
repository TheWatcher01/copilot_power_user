# Configuration VS Code recommandée

> Ces fichiers sont des **exemples** à copier dans votre `.vscode/` local.
> Ils ne sont pas dans `.vscode/` du repo pour ne pas parasiter votre
> configuration personnelle.

## Installation

```bash
# Depuis la racine du projet
mkdir -p .vscode
cp examples/vscode-config/settings.json .vscode/settings.json
cp examples/vscode-config/mcp.json .vscode/mcp.json
```

Le `.gitignore` exclut `.vscode/` — vos modifications locales ne seront
jamais committées par accident.

## Fichiers

| Fichier | Description |
|---------|-------------|
| [settings.json](settings.json) | Settings VS Code optimisés pour Copilot (instructions, agents, sécurité, éditeur) |
| [mcp.json](mcp.json) | Serveurs MCP configurés (Context7 pour la documentation technique) |

## Personnalisation

Ces fichiers sont un **point de départ**. Adaptez-les à votre workflow :

- Ajoutez vos propres serveurs MCP dans `mcp.json`
- Modifiez les patterns d'auto-approbation terminal selon vos outils
- Ajustez `maxRequests` selon la complexité de vos tâches
