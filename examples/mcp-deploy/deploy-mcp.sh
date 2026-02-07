#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════════════════════
# deploy-mcp.sh — Déploie la config MCP sur des serveurs distants via SSH
# ═══════════════════════════════════════════════════════════════════════════════
# Usage :
#   ./deploy-mcp.sh                    # Déploie sur tous les serveurs
#   ./deploy-mcp.sh vps-kb my-server   # Déploie sur des serveurs spécifiques
#
# Prérequis :
#   - Accès SSH configuré (~/.ssh/config) avec clés publiques
#   - Node.js + npx installés sur les serveurs distants
# ═══════════════════════════════════════════════════════════════════════════════

set -euo pipefail

# ─── Configuration ──────────────────────────────────────────────────────────
# Modifier cette liste avec vos serveurs (noms SSH ou IP)
DEFAULT_SERVERS=(
  "vps-kb"
  # "my-other-server"
  # "192.168.1.100"
)

# Fichier source (config MCP locale)
MCP_SOURCE="${MCP_SOURCE:-$HOME/.config/Code/User/mcp.json}"

# Destination sur le serveur distant
MCP_DEST=".config/Code/User/mcp.json"

# ─── Couleurs ───────────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# ─── Fonctions ──────────────────────────────────────────────────────────────
log_info()  { echo -e "${GREEN}✓${NC} $1"; }
log_warn()  { echo -e "${YELLOW}⚠${NC} $1"; }
log_error() { echo -e "${RED}✗${NC} $1"; }

check_prerequisites() {
  if [[ ! -f "$MCP_SOURCE" ]]; then
    log_error "Fichier source introuvable : $MCP_SOURCE"
    exit 1
  fi

  # Vérifier qu'il n'y a pas de secrets en clair
  if grep -qE '"[a-zA-Z0-9_-]{20,}"' "$MCP_SOURCE" 2>/dev/null; then
    if ! grep -q '${input:' "$MCP_SOURCE" && ! grep -q '${env:' "$MCP_SOURCE"; then
      log_warn "Le fichier semble contenir des secrets en clair."
      log_warn "Utilisez \${input:var} ou \${env:VAR} pour les sécuriser."
      read -r -p "Continuer quand même ? [y/N] " confirm
      [[ "$confirm" =~ ^[yY]$ ]] || exit 0
    fi
  fi
}

deploy_to_server() {
  local server="$1"
  local dest_dir
  dest_dir=$(dirname "$MCP_DEST")

  echo -e "\n→ Déploiement sur ${YELLOW}${server}${NC}..."

  # Créer le répertoire distant si nécessaire
  if ! ssh "$server" "mkdir -p ~/$dest_dir" 2>/dev/null; then
    log_error "Impossible de se connecter à $server"
    return 1
  fi

  # Copier le fichier
  if scp -q "$MCP_SOURCE" "$server:~/$MCP_DEST" 2>/dev/null; then
    log_info "$server : mcp.json déployé"
  else
    log_error "$server : échec du transfert"
    return 1
  fi

  # Vérifier que npx est disponible
  if ssh "$server" "command -v npx" &>/dev/null; then
    local npx_version
    npx_version=$(ssh "$server" "npx --version" 2>/dev/null)
    log_info "$server : npx $npx_version disponible"
  else
    log_warn "$server : npx non trouvé — les serveurs MCP stdio ne fonctionneront pas"
    log_warn "  Installer Node.js : curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash - && sudo apt-get install -y nodejs"
  fi
}

# ─── Main ───────────────────────────────────────────────────────────────────
main() {
  echo "═══════════════════════════════════════════════════"
  echo " MCP Config Deployer"
  echo "═══════════════════════════════════════════════════"
  echo "Source : $MCP_SOURCE"

  check_prerequisites

  # Utiliser les arguments ou la liste par défaut
  local servers=("${@:-${DEFAULT_SERVERS[@]}}")

  local success=0
  local failed=0

  for server in "${servers[@]}"; do
    if deploy_to_server "$server"; then
      ((success++))
    else
      ((failed++))
    fi
  done

  echo -e "\n═══════════════════════════════════════════════════"
  echo -e " Résultat : ${GREEN}${success} OK${NC}"
  [[ $failed -gt 0 ]] && echo -e "            ${RED}${failed} échec(s)${NC}"
  echo "═══════════════════════════════════════════════════"
}

main "$@"
