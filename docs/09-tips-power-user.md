# 09 — Tips Power User

> **Resume** : Raccourcis, commandes, diagnostics et astuces pour tirer le
> maximum de Copilot dans VS Code.
> **Prerequis** : [00 — Vue d'ensemble](00-overview.md)

---

## Diagnostics et troubleshooting

### Vue Diagnostics

La vue Diagnostics montre tout ce que Copilot a charge :

- **Acces** : clic droit dans la vue Chat → `Diagnostics`
- **Affiche** : agents, prompts, instructions, skills charges + erreurs
- **Utile pour** : verifier qu'un fichier de config est correctement detecte

### Commandes essentielles

| Commande | Raccourci | Fonction |
|----------|-----------|----------|
| `Chat: Configure Instructions` | — | Voir toutes les instructions chargees |
| `Chat: Configure Prompt Files` | — | Voir tous les prompts disponibles |
| `Chat: Configure Tool Sets` | — | Creer/modifier les tool sets |
| `Chat: Reset Tool Confirmations` | — | Reinitialiser les approbations d'outils |
| `MCP: List Servers` | — | Gerer les serveurs MCP |
| `MCP: Reset Cached Tools` | — | Rafraichir les outils MCP |
| `/init` | — | Generer automatiquement les instructions initiales |

## Raccourcis clavier

| Action | Windows/Linux | macOS |
|--------|--------------|-------|
| Ouvrir le Chat | `Ctrl+Alt+I` | `Cmd+Alt+I` |
| Inline Chat | `Ctrl+I` | `Cmd+I` |
| Quick Chat | `Ctrl+Shift+Alt+L` | `Cmd+Shift+Alt+L` |
| Accepter suggestion | `Tab` | `Tab` |
| Suggestion suivante | `Alt+]` | `Option+]` |
| Suggestion precedente | `Alt+[` | `Option+[` |

## Astuces productivite

### 1. Context References dans le chat

Ajouter du contexte manuellement avec `#` :

- `#file:path/to/file.ts` — inclure un fichier
- `#selection` — inclure la selection actuelle
- `#codebase` — recherche dans tout le codebase
- `#problems` — inclure les erreurs du workspace
- `#changes` — inclure les diffs git non commites
- `#tool:toolName` — forcer l'utilisation d'un outil

### 2. Multi-fichier avec l'agent

En mode agent (`@agent` ou agent custom), Copilot peut :
- Modifier plusieurs fichiers en une seule requete
- Creer de nouveaux fichiers
- Executer des commandes terminal
- Verifier les erreurs automatiquement

### 3. Inline Chat pour les petites modifications

`Ctrl+I` dans l'editeur ouvre un chat inline pour des modifications
chirurgicales sans quitter le fichier.

### 4. Prompt files comme macros

Creer des prompt files pour les taches repetitives :
- `/review` au lieu de retaper les criteres de revue
- `/scaffold` au lieu de recreer la structure manuellement
- `/prepare-pr` au lieu de rediger la description de PR

### 5. Settings Sync

Synchroniser vos prompts et instructions entre machines :
`Settings Sync: Configure` → activer `Prompts and Instructions`

## Configuration optimale

### Settings recommandes

Voir [examples/vscode-config/settings.json](../examples/vscode-config/settings.json) pour la configuration
complete. Points cles :

```jsonc
{
  // Activer toutes les features de personnalisation
  "github.copilot.chat.codeGeneration.useInstructionFiles": true,
  "chat.useAgentsMdFile": true,
  "chat.useAgentSkills": true,
  "chat.includeApplyingInstructions": true,

  // Agent performant
  "github.copilot.chat.agent.maxRequests": 30,
  "github.copilot.chat.agent.autoFix": true,

  // Validation Markdown
  "markdown.validate.enabled": true
}
```

## Workflow quotidien recommande

1. **Demarrer** : ouvrir le Chat, verifier que les agents sont dans le dropdown
2. **Planifier** : `@Planner` pour analyser la tache
3. **Implementer** : handoff vers `@Implementer`
4. **Valider** : `/review` pour une revue rapide
5. **Commiter** : Copilot genere le message de commit
6. **Apprendre** : `/learn` en fin de session pour capturer les lecons

## References

- [COPILOT-FILES-INDEX.md — Section 10](../COPILOT-FILES-INDEX.md)
- [Doc officielle : Overview](https://code.visualstudio.com/docs/copilot/customization/overview)
