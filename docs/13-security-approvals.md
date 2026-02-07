# 13 — Securite et approbations

> **Resume** : Configurer les mecanismes d'approbation des outils, du terminal
> et des URLs pour securiser l'utilisation de Copilot en mode agent.
> **Prerequis** : [05 — MCP Tools](05-mcp-tools-toolsets.md)
> **Fichier de reference** : [settings.json](../examples/vscode-config/settings.json)

---

## Concepts cles

Quand Copilot travaille en mode agent, il peut :

- Executer des commandes terminal
- Appeler des outils MCP
- Acceder a des URLs
- Modifier des fichiers

Chaque action passe par un systeme d'approbation a 2 niveaux pour
prevenir les operations dangereuses.

## Les 3 types d'approbation

### 1. Tool Approval

Quand un agent veut utiliser un outil (MCP ou built-in), une approbation
est demandee.

```jsonc
// Auto-approuver certains outils specifiques
"chat.tools.eligibleForAutoApproval": {
  "codebase": true,
  "search": true,
  "problems": true,
  // Ne PAS auto-approuver les outils destructifs
  "editFiles": false,
  "runInTerminal": false
}
```

### 2. Terminal Approval

Quand un agent veut executer une commande terminal, une approbation est
demandee avec le contenu exact de la commande.

```jsonc
// Patterns regex pour les commandes sures a auto-approuver
"chat.tools.terminal.autoApprove": {
  "npm test": true,
  "npm run lint": true,
  "npm run build": true,
  "python -m pytest": true,
  "ruff check": true,
  "git status": true,
  "git diff": true
}
```

Regles pour les patterns :

- Approuver uniquement les commandes **en lecture** ou **idempotentes**
- Ne jamais approuver `rm`, `sudo`, `curl | bash`, `npm publish`
- Utiliser des patterns precis, pas des regex trop larges

### 3. URL Approval

Quand un agent veut acceder a une URL (via `#tool:fetch` ou MCP), une
approbation est demandee.

```jsonc
// Patterns glob pour les URLs autorisees
"chat.tools.urls.autoApprove": {
  "https://api.github.com/**": true,
  "https://registry.npmjs.org/**": true,
  "https://pypi.org/**": true
}
```

## Terminal Sandboxing

Sur Linux et macOS, Copilot peut executer les commandes dans un sandbox
qui limite l'acces au systeme de fichiers et au reseau.

```jsonc
{
  // Activer le sandbox
  "chat.tools.terminal.sandbox.enabled": true,

  // Restreindre l'acces fichiers
  "chat.tools.terminal.sandbox.linuxFileSystem": {
    "allowWrite": ["${workspaceFolder}/**"],
    "denyWrite": ["/etc/**", "/usr/**"],
    "denyRead": ["${userHome}/.ssh/**", "${userHome}/.gnupg/**"],
  },

  // Restreindre le reseau
  "chat.tools.terminal.sandbox.network": {
    "allowedDomains": ["registry.npmjs.org", "pypi.org", "api.github.com"],
  },
}
```

## Niveaux de securite recommandes

### Niveau 1 : Prudent (recommande pour debuter)

```jsonc
{
  "chat.tools.autoApprove": false,
  // Tout est approuve manuellement
}
```

### Niveau 2 : Equilibre (recommande pour la productivite)

```jsonc
{
  "chat.tools.terminal.autoApprove": {
    "npm test": true,
    "npm run lint": true,
    "git status": true,
    "git diff": true,
  },
  "chat.tools.terminal.sandbox.enabled": true,
}
```

### Niveau 3 : Avance (pour les power users)

```jsonc
{
  "chat.tools.eligibleForAutoApproval": {
    "codebase": true,
    "search": true,
    "problems": true,
    "usages": true,
    "changes": true,
  },
  "chat.tools.terminal.autoApprove": {
    "npm test": true,
    "npm run lint": true,
    "npm run build": true,
    "python -m pytest": true,
    "ruff": true,
    "git status": true,
    "git diff": true,
    "git log": true,
  },
  "chat.tools.terminal.sandbox.enabled": true,
}
```

### Niveau 4 : DANGER — Tout auto-approuve

```jsonc
{
  // NE JAMAIS UTILISER EN PRODUCTION
  "chat.tools.global.autoApprove": true,
}
```

## Bonnes pratiques

1. **Principe du moindre privilege** : n'approuver que ce qui est necessaire
2. **Sandbox actif** : toujours activer le sandbox quand disponible
3. **Patterns precis** : pas de regex catch-all (`.*`)
4. **Revue reguliere** : revoir les approbations periodiquement
5. **SSH/GPG proteges** : toujours dans `denyRead`

## Commandes utiles

| Commande                         | Fonction                                    |
| -------------------------------- | ------------------------------------------- |
| `Chat: Reset Tool Confirmations` | Reinitialiser toutes les approbations       |
| `MCP: Reset Trust`               | Reinitialiser la confiance des serveurs MCP |

## References

- [Instructions securite](../.github/instructions/security.instructions.md)
- [Settings securite](../COPILOT-FILES-INDEX.md)
- [Doc officielle : MCP Servers](https://code.visualstudio.com/docs/copilot/customization/mcp-servers)
