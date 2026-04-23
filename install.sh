#!/usr/bin/env bash
# Orchestrated Engineering Stack, setup automat pentru Claude Code
# Instalează MCP servers (Playwright, Context7), copiază agenți specializați
# și afișează instrucțiuni pentru plugin-ul claude-mem.

set -euo pipefail

# Culori
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

info()    { echo -e "${BLUE}i${NC}  $1"; }
success() { echo -e "${GREEN}OK${NC} $1"; }
warn()    { echo -e "${YELLOW}!${NC}  $1"; }
error()   { echo -e "${RED}X${NC}  $1"; exit 1; }

REPO_ROOT="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo ""
echo "============================================================="
echo "   Orchestrated Engineering Stack, setup Claude Code"
echo "============================================================="
echo ""

if [[ ! -d "$REPO_ROOT/agents" ]]; then
    error "Nu găsesc folderul agents/. Rulează install.sh din rădăcina repo-ului."
fi

# 1. Pre-requisites
info "Verific pre-requisites"

command -v claude >/dev/null 2>&1 || error "Claude Code CLI lipsește. Instalează de aici: https://code.claude.com/docs/en/setup"
success "Claude Code CLI găsit la: $(command -v claude)"

command -v node >/dev/null 2>&1 || error "Node.js lipsește (necesar pentru Playwright MCP). Instalează de aici: https://nodejs.org"
success "Node.js găsit: $(node --version)"

# 2. MCP servers
echo ""
info "Configurez MCP servers (scope user, disponibile în toate proiectele)"

if claude mcp list 2>/dev/null | grep -qi "^playwright"; then
    warn "Playwright MCP este deja configurat, sar peste"
else
    claude mcp add --transport stdio --scope user playwright -- npx -y @playwright/mcp@latest
    success "Playwright MCP adăugat"
fi

if claude mcp list 2>/dev/null | grep -qi "^context7"; then
    warn "Context7 MCP este deja configurat, sar peste"
else
    claude mcp add --transport http --scope user context7 https://mcp.context7.com/mcp
    success "Context7 MCP adăugat"
fi

# 3. Agenți
echo ""
info "Copiez agenții în ~/.claude/agents/"

mkdir -p "$HOME/.claude/agents"

for agent_file in "$REPO_ROOT/agents/"*.md; do
    agent_name=$(basename "$agent_file")
    target="$HOME/.claude/agents/$agent_name"
    if [[ -f "$target" ]]; then
        cp "$target" "$target.bak.$(date +%s)"
        warn "$agent_name există deja, backup creat la $agent_name.bak.*"
    fi
    cp "$agent_file" "$target"
    success "$agent_name"
done

# 4. Plugin claude-mem (manual)
echo ""
info "Plugin claude-mem (pas manual, o singură dată)"
echo ""
echo "   Deschide o sesiune Claude Code nouă și rulează:"
echo ""
echo "     /plugin marketplace add thedotmack/claude-mem"
echo "     /plugin install claude-mem@thedotmack"
echo ""
echo "   Confirmă când te întreabă."

# Final
echo ""
echo "============================================================="
echo "   Setup complet"
echo "============================================================="
echo ""
echo "Verifică MCP-urile cu:  claude mcp list"
echo "Agenții se activează automat când îndeplinesc condițiile lor."
echo ""
