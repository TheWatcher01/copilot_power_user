# MCP Deploy — Synchroniser la config MCP sur des serveurs distants

## Le problème

Quand tu travailles en **Remote-SSH** avec VS Code, le VS Code Server tourne
sur le serveur distant et lit la `mcp.json` **de ce serveur** — pas celle de ta
machine locale. Résultat : tes serveurs MCP ne sont pas disponibles.

## La solution

Le script `deploy-mcp.sh` copie ta config MCP locale vers un ou plusieurs
serveurs distants via SSH.

## Usage

```bash
# Déployer sur tous les serveurs configurés dans le script
./deploy-mcp.sh

# Déployer sur des serveurs spécifiques
./deploy-mcp.sh vps-kb my-other-server 192.168.1.100
```

## Configuration

1. Modifier la liste `DEFAULT_SERVERS` dans le script avec vos noms SSH
2. Vérifier que vos clés SSH sont configurées (`~/.ssh/config`)
3. S'assurer que Node.js + npx sont installés sur les serveurs distants

## Ce que fait le script

1. Vérifie que `~/.config/Code/User/mcp.json` existe localement
2. Alerte si des secrets sont en clair (recommande `${input:}` ou `${env:}`)
3. Crée `~/.config/Code/User/` sur le serveur distant si nécessaire
4. Copie le fichier via `scp`
5. Vérifie que `npx` est disponible sur le serveur distant

## Prérequis sur les serveurs distants

```bash
# Installer Node.js (LTS)
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt-get install -y nodejs
```

## Alternatives

| Méthode | Avantage | Inconvénient |
|---------|----------|--------------|
| **Ce script** (scp) | Simple, explicite | Manuel à chaque changement |
| **Dotfiles repo** | Automatisé via git pull | Setup initial plus lourd |
| **Ansible/Chezmoi** | Scalable, idempotent | Overkill pour quelques serveurs |

## Sécurité

Le script vérifie que ta `mcp.json` ne contient pas de secrets en clair.
Toujours utiliser :
- `${input:var_name}` — VS Code demande la valeur via un prompt sécurisé
- `${env:VAR_NAME}` — lit depuis les variables d'environnement du serveur
