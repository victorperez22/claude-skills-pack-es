#!/bin/bash
# Claude Skills Pack ES — instalador interactivo
# Instala una seleccion curada de skills, MCPs y repos para Claude Code

set -e

CYAN='\033[0;36m'
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo -e "${CYAN}=================================================${NC}"
echo -e "${CYAN}  Claude Skills Pack ES — Instalador interactivo${NC}"
echo -e "${CYAN}=================================================${NC}"
echo ""
echo "Te pregunto por categoria. Responde y/n."
echo ""

SKILLS_DIR="$HOME/.claude/skills"
AGENTS_DIR="$HOME/.claude/agents"
mkdir -p "$SKILLS_DIR" "$AGENTS_DIR"

WORK_DIR=$(mktemp -d)
cd "$WORK_DIR"

ask() {
    local prompt="$1"
    if [ -t 0 ]; then
        read -p "$prompt (y/n): " -n 1 -r
        echo
        [[ $REPLY =~ ^[Yy]$ ]]
    else
        return 1
    fi
}

install_repo_as_skill() {
    local name="$1"
    local repo_url="$2"
    local subpath="$3"

    echo -e "  ${BLUE}Instalando${NC} $name..."
    if [ -n "$subpath" ]; then
        git clone --depth 1 "$repo_url" "$WORK_DIR/$name" >/dev/null 2>&1
        mkdir -p "$SKILLS_DIR/$name"
        cp -r "$WORK_DIR/$name/$subpath/"* "$SKILLS_DIR/$name/" 2>/dev/null || true
    else
        git clone --depth 1 "$repo_url" "$SKILLS_DIR/$name" >/dev/null 2>&1
    fi
    echo -e "  ${GREEN}[OK]${NC} $name instalado"
}

clone_repo_local() {
    local name="$1"
    local repo_url="$2"
    local target="$HOME/claude-tools/$name"

    mkdir -p "$HOME/claude-tools"
    if [ -d "$target" ]; then
        echo -e "  ${YELLOW}[!]${NC} $name ya existe en $target — saltando"
    else
        echo -e "  ${BLUE}Clonando${NC} $name en $target..."
        git clone --depth 1 "$repo_url" "$target" >/dev/null 2>&1
        echo -e "  ${GREEN}[OK]${NC} $name clonado"
    fi
}

# ==========================
# 1. Desarrollo con IA
# ==========================
echo -e "${CYAN}--- Desarrollo con IA ---${NC}"

if ask "Task Master AI (dividir tareas complejas)"; then
    clone_repo_local "claude-task-master" "https://github.com/eyaltoledano/claude-task-master.git"
fi

if ask "Playwright MCP (control navegador)"; then
    clone_repo_local "mcp-playwright" "https://github.com/executeautomation/mcp-playwright.git"
fi

if ask "gstack (arranque full-stack)"; then
    clone_repo_local "gstack" "https://github.com/garrytan/gstack.git"
fi

# ==========================
# 2. Marketing y contenido
# ==========================
echo ""
echo -e "${CYAN}--- Marketing y contenido ---${NC}"

if ask "Marketing Claude Code (Victor Perez) — 14 skills de marketing en castellano"; then
    curl -fsSL https://raw.githubusercontent.com/victorperez22/marketing-claude-code/main/install.sh | bash
fi

if ask "Claude SEO (auditoria SEO)"; then
    clone_repo_local "claude-seo" "https://github.com/AgriciDaniel/claude-seo.git"
fi

if ask "Brand Guidelines (skill oficial Anthropic)"; then
    install_repo_as_skill "brand-guidelines" "https://github.com/anthropics/skills.git" "skills/brand-guidelines"
fi

# ==========================
# 3. Investigacion
# ==========================
echo ""
echo -e "${CYAN}--- Investigacion ---${NC}"

if ask "autoresearch by Karpathy"; then
    clone_repo_local "autoresearch" "https://github.com/karpathy/autoresearch.git"
fi

if ask "Tavily MCP (busqueda web)"; then
    clone_repo_local "tavily-mcp" "https://github.com/tavily-ai/tavily-mcp.git"
    echo -e "  ${YELLOW}[!]${NC} Tavily necesita API key. Configurala segun instrucciones del repo."
fi

if ask "Firecrawl (scraping)"; then
    clone_repo_local "firecrawl" "https://github.com/mendableai/firecrawl.git"
fi

# ==========================
# 4. Documentos y productividad
# ==========================
echo ""
echo -e "${CYAN}--- Documentos y productividad ---${NC}"

if ask "Bundle oficial Anthropic: PDF + XLSX + PPTX"; then
    for sk in pdf xlsx pptx; do
        install_repo_as_skill "$sk" "https://github.com/anthropics/skills.git" "skills/$sk"
    done
fi

if ask "Doc co-authoring (skill oficial)"; then
    install_repo_as_skill "doc-coauthoring" "https://github.com/anthropics/skills.git" "skills/doc-coauthoring"
fi

if ask "Obsidian Skills (si usas Obsidian)"; then
    clone_repo_local "obsidian-skills" "https://github.com/kepano/obsidian-skills.git"
fi

# ==========================
# 5. Orquestacion y automatizacion
# ==========================
echo ""
echo -e "${CYAN}--- Orquestacion y automatizacion ---${NC}"

if ask "Superpowers (paquete multi-agente)"; then
    clone_repo_local "superpowers" "https://github.com/obra/superpowers.git"
fi

if ask "claude-squad (multiples agentes en paralelo)"; then
    clone_repo_local "claude-squad" "https://github.com/smtg-ai/claude-squad.git"
fi

if ask "n8n (automatizacion clasica con nodos de Claude)"; then
    clone_repo_local "n8n" "https://github.com/n8n-io/n8n.git"
fi

# ==========================
# Bonus
# ==========================
echo ""
echo -e "${CYAN}--- Bonus ---${NC}"

if ask "Skill Creator oficial (crear tus propias skills)"; then
    install_repo_as_skill "skill-creator" "https://github.com/anthropics/skills.git" "skills/skill-creator"
fi

if ask "promptfoo (testing de prompts)"; then
    clone_repo_local "promptfoo" "https://github.com/promptfoo/promptfoo.git"
fi

# Limpieza
rm -rf "$WORK_DIR"

echo ""
echo -e "${GREEN}=================================================${NC}"
echo -e "${GREEN}  Instalacion terminada${NC}"
echo -e "${GREEN}=================================================${NC}"
echo ""
echo "Skills oficiales en:  $SKILLS_DIR"
echo "Repos locales en:     $HOME/claude-tools/"
echo ""
echo "Abre una nueva sesion de Claude Code para usar las skills instaladas."
echo "Repos en claude-tools/ los usas con su propia CLI o MCP — revisa el README de cada uno."
echo ""
