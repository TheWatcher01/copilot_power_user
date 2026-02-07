# 10 — Awesome Copilot — Catalogue de ressources

> **Resume** : Selection curatee de ressources communautaires, extensions,
> skills et MCP servers pour enrichir votre setup Copilot.
> **Source** : [github/awesome-copilot](https://github.com/github/awesome-copilot)

---

## Ressources officielles

| Ressource             | Description                       | Lien                                                                                       |
| --------------------- | --------------------------------- | ------------------------------------------------------------------------------------------ |
| Documentation VS Code | Guide complet de personnalisation | [code.visualstudio.com](https://code.visualstudio.com/docs/copilot/customization/overview) |
| Agent Skills spec     | Standard ouvert pour les skills   | [agentskills.io](https://agentskills.io/)                                                  |
| MCP spec              | Standard ouvert pour les outils   | [modelcontextprotocol.io](https://modelcontextprotocol.io/)                                |
| Awesome Copilot       | Liste curatee communautaire       | [github/awesome-copilot](https://github.com/github/awesome-copilot)                        |
| MCP Servers officiels | Serveurs MCP maintenus            | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers)            |

## Skills communautaires

Le repo [awesome-copilot](https://github.com/github/awesome-copilot) reference
des skills communautaires couvrant :

- **Testing** : generation de tests, TDD
- **Documentation** : generation de docs, README
- **Security** : audit OWASP, analyse de vulnerabilites
- **DevOps** : CI/CD, Docker, Kubernetes
- **Frameworks** : React, Next.js, Django, FastAPI

### Installation d'une skill communautaire

```bash
# Cloner la skill dans .github/skills/
git clone https://github.com/user/skill-name .github/skills/skill-name

# Ou pour une skill user-level (cross-workspaces)
git clone https://github.com/user/skill-name ~/.copilot/skills/skill-name
```

Les skills compatibles [agentskills.io](https://agentskills.io/) sont
immediatement detectees par Copilot.

## MCP Servers populaires

| Serveur          | Description                    | Type        |
| ---------------- | ------------------------------ | ----------- |
| Context7         | Documentation technique a jour | stdio (npx) |
| GitHub MCP       | Interaction avec l'API GitHub  | stdio       |
| Filesystem MCP   | Operations fichiers avancees   | stdio       |
| Browser MCP      | Navigation web automatisee     | stdio       |
| PostgreSQL MCP   | Interaction avec PostgreSQL    | stdio       |
| Brave Search MCP | Recherche web                  | stdio       |

### Configuration rapide

```jsonc
// .vscode/mcp.json
{
  "servers": {
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"],
    },
    "github": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "${input:github-token}",
      },
    },
  },
  "inputs": [
    {
      "type": "promptString",
      "id": "github-token",
      "description": "GitHub Personal Access Token",
      "password": true,
    },
  ],
}
```

## Extensions VS Code complementaires

| Extension           | Editeur | Utile pour                      |
| ------------------- | ------- | ------------------------------- |
| GitHub Copilot      | VS Code | Base — agent, chat, completions |
| GitHub Copilot Chat | VS Code | Chat et agents                  |
| Ruff                | VS Code | Linting Python rapide           |
| Prettier            | VS Code | Formatage multi-langages        |
| ESLint              | VS Code | Linting TypeScript/JavaScript   |

## Ou trouver plus de ressources

- **Skills** : [awesome-copilot/skills](https://github.com/github/awesome-copilot/tree/main/skills)
- **Prompts** : [awesome-copilot/prompts](https://github.com/github/awesome-copilot/tree/main/prompts)
- **Instructions** : [awesome-copilot/instructions](https://github.com/github/awesome-copilot/tree/main/instructions)
- **MCP servers** : [MCP Registry](https://github.com/mcp)
- **Anthropic skills** : [anthropics/skills](https://github.com/anthropics/skills)

## References

- [awesome-copilot](https://github.com/github/awesome-copilot)
- [agentskills.io](https://agentskills.io/)
- [MCP Specification](https://spec.modelcontextprotocol.io/)
