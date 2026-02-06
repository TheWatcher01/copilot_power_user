# 02 — Prompt Files

> **Resume** : Creer des slash commands reutilisables pour automatiser des
> taches recurrentes dans le chat Copilot.
> **Prerequis** : [01 — Custom Instructions](01-custom-instructions.md)
> **Fichiers de reference** : [.github/prompts/](../.github/prompts/)

---

## Concepts cles

Un prompt file est un fichier `.prompt.md` qui definit un slash command
reutilisable. Quand vous tapez `/scaffold` dans le chat, Copilot charge le
fichier `scaffold.prompt.md` et execute les instructions qu'il contient.

Avantages par rapport a un message tape manuellement :
- **Reutilisable** : meme prompt a chaque invocation
- **Parametrable** : variables `${input:...}` pour les entrees dynamiques
- **Outille** : liste d'outils specifiques dans le frontmatter
- **Partageable** : versionne dans git, partage avec l'equipe

## Configuration

### Emplacement

Les prompt files sont detectes dans :
- `.github/prompts/` (emplacement recommande)
- Dossiers additionnels via `chat.promptFilesLocations`
- Profil utilisateur VS Code (cross-workspaces)

### Frontmatter complet

```yaml
---
name: "command-name"        # Nom apres / dans le chat
description: "Description"  # Affiché dans le picker
argument-hint: "Placeholder" # Hint dans l'input
agent: "agent"              # ask | edit | agent | <custom-agent-name>
model: "Claude Sonnet 4"    # Modele force (optionnel)
tools:                      # Outils disponibles
  - "codebase"
  - "search"
  - "editFiles"
  - "myMcpServer/*"         # Tous les tools d'un MCP server
  - "reader"                # Tool set par nom
---
```

### Variables

| Variable | Description |
|----------|-------------|
| `${file}` | Chemin du fichier actif |
| `${selection}` / `${selectedText}` | Texte selectionne |
| `${fileBasename}` | Nom du fichier actif |
| `${fileDirname}` | Dossier du fichier actif |
| `${workspaceFolder}` | Chemin du workspace |
| `${input:name}` | Demande un input a l'utilisateur |
| `${input:name:placeholder}` | Input avec placeholder |

### Priorite des outils

L'ordre de priorite pour les outils est :
1. Outils specifies dans le prompt file (`tools:`)
2. Outils du custom agent reference par `agent:`
3. Outils par defaut de l'agent selectionne

## Exemples operationnels

Ce workspace fournit 6 prompt files :

| Commande | Fichier | Fonction |
|----------|---------|----------|
| `/scaffold` | [scaffold.prompt.md](../.github/prompts/scaffold.prompt.md) | Generer la structure d'un composant |
| `/review` | [review.prompt.md](../.github/prompts/review.prompt.md) | Revue de code multicriteres |
| `/fix-tests` | [fix-tests.prompt.md](../.github/prompts/fix-tests.prompt.md) | Diagnostiquer et corriger les tests |
| `/prepare-pr` | [prepare-pr.prompt.md](../.github/prompts/prepare-pr.prompt.md) | Generer la description d'une PR |
| `/learn` | [learn.prompt.md](../.github/prompts/learn.prompt.md) | Extraire les lecons de session |
| `/security-audit` | [security-audit.prompt.md](../.github/prompts/security-audit.prompt.md) | Audit de securite complet |

### Exemple : `/scaffold`

```yaml
---
name: "scaffold"
description: "Generer la structure de fichiers pour un nouveau composant"
argument-hint: "Decris le composant a creer"
agent: "agent"
tools:
  - "codebase"
  - "search"
  - "editFiles"
  - "createFile"
---

# Scaffold

Tu es un agent de scaffolding. Analyse la demande et cree les fichiers...
```

## Invocation

3 manieres d'invoquer un prompt file :
1. Taper `/command-name` dans le chat
2. `Chat: Run Prompt` depuis la Command Palette
3. Bouton play dans l'editeur quand le `.prompt.md` est ouvert

## Pieges courants

| Piege | Symptome | Solution |
|-------|----------|----------|
| Nom de commande avec espaces | Commande introuvable | Utiliser des tirets : `fix-tests` |
| `tools` vide | Agent sans outils | Lister explicitement les outils necessaires |
| `agent` manquant | Utilise l'agent par defaut | Specifier `agent: "agent"` pour le mode agent |
| Variable inexistante | `${undefined}` dans le prompt | Verifier l'orthographe exacte |

## References

- [Doc officielle : Prompt Files](https://code.visualstudio.com/docs/copilot/customization/prompt-files)
- [COPILOT-FILES-INDEX.md — Section 2](../COPILOT-FILES-INDEX.md)
