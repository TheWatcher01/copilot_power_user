# 05 — MCP Servers, Tools et Tool Sets

> **Resume** : Connecter des outils et services externes a Copilot via le
> Model Context Protocol (MCP) et organiser les outils avec les Tool Sets.
> **Prerequis** : [03 — Custom Agents](03-custom-agents.md)
> **Fichiers de reference** : [examples/vscode-config/mcp.json](../examples/vscode-config/mcp.json)

---

## Concepts cles

### MCP (Model Context Protocol)

MCP est un standard ouvert qui permet a Copilot de communiquer avec des
serveurs externes fournissant des outils (tools), des ressources (resources),
des prompts et meme des interfaces (MCP Apps).

### Types de serveurs

| Type | Transport | Usage |
|------|-----------|-------|
| `stdio` | Processus local (stdin/stdout) | CLIs, outils locaux |
| `http` | HTTP avec streaming | APIs distantes |
| `sse` | Server-Sent Events | APIs distantes (legacy) |

### Tool Sets

Les Tool Sets sont des groupes nommes d'outils, utilisables comme raccourcis
dans les agents et prompts. Ils permettent de filtrer les outils disponibles
(limite : 128 outils par requete).

## Configuration MCP

### Fichier `.vscode/mcp.json`

```jsonc
{
  "servers": {
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"]
    },
    "remoteApi": {
      "type": "http",
      "url": "https://api.example.com/mcp",
      "headers": {
        "Authorization": "Bearer ${input:api-token}"
      }
    }
  },
  "inputs": [
    {
      "type": "promptString",
      "id": "api-token",
      "description": "Token API pour le serveur distant",
      "password": true
    }
  ]
}
```

### Variables securisees

Utiliser `${input:id}` pour les valeurs sensibles. Les inputs sont definis
dans la section `inputs` du fichier et demandes a l'utilisateur au premier
demarrage.

### Conventions de nommage

- camelCase : `"context7"`, `"githubApi"`
- Pas d'espaces ni de caracteres speciaux
- Nom unique et descriptif

## Tool Sets

### Creation

Les Tool Sets sont crees via la commande `Chat: Configure Tool Sets`.
Le fichier genere est un `.jsonc` gere par VS Code.

```jsonc
{
  "reader": {
    "tools": ["changes", "codebase", "fetch", "problems", "usages"],
    "description": "Outils de lecture et collecte de contexte",
    "icon": "book"
  },
  "writer": {
    "tools": ["editFiles", "createFile", "runInTerminal"],
    "description": "Outils d'ecriture et modification",
    "icon": "edit"
  }
}
```

### Utilisation

- Dans le chat : `#reader` ou `#writer`
- Dans le frontmatter `tools:` d'un agent/prompt : `"reader"`, `"writer"`
- Les Tool Sets pre-definis par VS Code : `#edit`, `#search`

### Limite des 128 outils

Copilot a une limite de 128 outils par requete. Si vous utilisez beaucoup
de MCP servers, utilisez les Tool Sets pour filtrer et ne garder que les
outils pertinents.

## Exemple operationnel

Ce workspace configure Context7 pour la documentation technique :

```jsonc
// .vscode/mcp.json
{
  "servers": {
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"]
    }
  }
}
```

Utilisation dans un agent :
```yaml
tools:
  - "context7/*"  # Tous les outils de Context7
```

## Fonctionnalites MCP

| Feature | Description | Support |
|---------|-------------|---------|
| Tools | Outils invoques par l'agent | Stable |
| Resources | Fichiers/donnees accessibles | Stable |
| Prompts | Prompts preconfigures du serveur | Stable |
| MCP Apps | UI interactives dans le chat | Experimental |
| Sampling | Le serveur demande une completion au modele | Experimental |

## MCP en Remote-SSH / WSL

### Le probleme

Quand VS Code est connecte en **Remote-SSH** ou **WSL**, le VS Code Server
tourne sur la machine distante. Il lit la `mcp.json` **de ce serveur** — pas
celle de la machine locale. Vos serveurs MCP semblent absents.

### Strategie recommandee

| Emplacement | Usage | Avantage |
|-------------|-------|----------|
| `~/.config/Code/User/mcp.json` (distant) | Config globale sur chaque serveur | Disponible pour tous les workspaces |
| `.vscode/mcp.json` (workspace) | Overrides par projet | Specifique, gitignored |

**Approche optimale** :

1. Installer les MCP **cote Linux** (WSL ou serveur distant), pas Windows
2. Utiliser `/usr/bin/npx` comme commande (chemin absolu, pas de confusion)
3. Deployer la config via le script [deploy-mcp.sh](../examples/mcp-deploy/deploy-mcp.sh)
4. Activer/desactiver les serveurs par workspace dans le panneau MCP

```bash
# Deployer la config MCP sur tous vos serveurs
./examples/mcp-deploy/deploy-mcp.sh

# Ou sur un serveur specifique
./examples/mcp-deploy/deploy-mcp.sh vps-kb
```

### Prerequis sur le serveur distant

```bash
# Node.js + npx requis pour les serveurs MCP stdio
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### Securiser les credentials

Ne jamais mettre de cles API en clair dans `mcp.json`. Utiliser :

```jsonc
// Prompt securise (VS Code demande la valeur au lancement)
"headers": { "API_KEY": "${input:my_api_key}" }

// Variable d'environnement (lue depuis le shell du serveur)
"env": { "API_KEY": "${env:MY_API_KEY}" }
```

## Pieges courants

| Piege | Symptome | Solution |
|-------|----------|----------|
| Serveur pas demarre | Outils indisponibles | Verifier le panneau MCP servers |
| `npx` pas installe | Erreur de commande | Installer Node.js |
| Trop d'outils | Depassement limite 128 | Utiliser des Tool Sets pour filtrer |
| Credentials en clair | Risque securite | Utiliser `${input:id}` avec `password: true` |
| Remote-SSH : MCP absents | Config locale non lue | Deployer `mcp.json` sur le serveur distant |
| WSL : chemins Windows | `npx.cmd` introuvable | Utiliser `/usr/bin/npx` (cote Linux) |

## References

- [Doc officielle : MCP Servers](https://code.visualstudio.com/docs/copilot/customization/mcp-servers)
- [Doc officielle : Tools in Chat](https://code.visualstudio.com/docs/copilot/chat/chat-tools)
- [MCP Specification](https://spec.modelcontextprotocol.io/)
- [COPILOT-FILES-INDEX.md — Sections 5-6](../COPILOT-FILES-INDEX.md)
