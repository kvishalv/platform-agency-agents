#!/usr/bin/env bash
# Platform Reliability Agents — Install Script
# Copies agents to ~/.claude/agents/ for Claude Code integration

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
CLAUDE_AGENTS_DIR="${HOME}/.claude/agents"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_header() {
    echo ""
    echo -e "${BLUE}🛤️  Platform Reliability Agents — Installer${NC}"
    echo "==========================================="
}

print_success() { echo -e "${GREEN}✓${NC} $1"; }
print_info()    { echo -e "${BLUE}→${NC} $1"; }
print_warn()    { echo -e "${YELLOW}⚠${NC} $1"; }
print_error()   { echo -e "${RED}✗${NC} $1"; }

usage() {
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  --division <name>   Install only a specific division"
    echo "                      (platform|reliability|observability|security|specialized)"
    echo "  --dry-run           Show what would be installed without copying"
    echo "  --list              List all available agents"
    echo "  --uninstall         Remove all platform-reliability agents from ~/.claude/agents/"
    echo "  -h, --help          Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0                              # Install all agents"
    echo "  $0 --division observability     # Install only observability agents"
    echo "  $0 --dry-run                    # Preview what would be installed"
    echo "  $0 --uninstall                  # Remove installed agents"
}

list_agents() {
    echo ""
    echo "Available agents:"
    echo ""
    for division in platform reliability observability security specialized; do
        if [ -d "$REPO_DIR/$division" ]; then
            echo -e "${BLUE}  $division/${NC}"
            for agent_file in "$REPO_DIR/$division"/*.md; do
                if [ -f "$agent_file" ]; then
                    agent_name=$(basename "$agent_file" .md)
                    # Extract vibe from frontmatter
                    vibe=$(grep "^vibe:" "$agent_file" | sed 's/^vibe: //' | tr -d '"')
                    echo "    🔹 $agent_name"
                    echo "       $vibe"
                fi
            done
            echo ""
        fi
    done
}

install_agents() {
    local division_filter="${1:-}"
    local dry_run="${2:-false}"

    mkdir -p "$CLAUDE_AGENTS_DIR"

    local installed=0
    local skipped=0

    for division in platform reliability observability security specialized; do
        # Filter by division if specified
        if [ -n "$division_filter" ] && [ "$division" != "$division_filter" ]; then
            continue
        fi

        if [ ! -d "$REPO_DIR/$division" ]; then
            continue
        fi

        print_info "Installing $division agents..."

        for agent_file in "$REPO_DIR/$division"/*.md; do
            if [ ! -f "$agent_file" ]; then
                continue
            fi

            agent_name=$(basename "$agent_file" .md)
            dest="$CLAUDE_AGENTS_DIR/$agent_name.md"

            if [ "$dry_run" = "true" ]; then
                echo "  [DRY RUN] Would copy: $division/$agent_name.md → $dest"
                ((installed++))
            else
                cp "$agent_file" "$dest"
                print_success "Installed: $agent_name"
                ((installed++))
            fi
        done
    done

    echo ""
    if [ "$dry_run" = "true" ]; then
        echo -e "${YELLOW}DRY RUN: Would install $installed agents to $CLAUDE_AGENTS_DIR${NC}"
    else
        echo -e "${GREEN}✓ Installed $installed agents to $CLAUDE_AGENTS_DIR${NC}"
        echo ""
        echo "Activate any agent in Claude Code:"
        echo '  "Use the Site Reliability Engineer agent to define SLOs for our API."'
        echo '  "Use the Observability Engineer to set up OpenTelemetry for this service."'
        echo '  "Use the Chaos Engineer to design a game day for database failures."'
    fi
}

uninstall_agents() {
    local removed=0

    # Only remove agents that came from this repo (by checking frontmatter markers)
    local platform_agents=(
        "platform-engineer" "kubernetes-operator" "infrastructure-architect"
        "service-mesh-engineer" "developer-experience-engineer"
    )
    local reliability_agents=(
        "site-reliability-engineer" "incident-commander" "chaos-engineer"
    )
    local observability_agents=(
        "observability-engineer" "alerting-strategist" "capacity-planner"
    )
    local security_agents=(
        "platform-security-engineer"
    )
    local specialized_agents=(
        "finops-analyst" "release-engineer"
    )

    local all_agents=(
        "${platform_agents[@]}"
        "${reliability_agents[@]}"
        "${observability_agents[@]}"
        "${security_agents[@]}"
        "${specialized_agents[@]}"
    )

    print_info "Removing platform reliability agents from $CLAUDE_AGENTS_DIR..."
    echo ""

    for agent in "${all_agents[@]}"; do
        dest="$CLAUDE_AGENTS_DIR/$agent.md"
        if [ -f "$dest" ]; then
            rm "$dest"
            print_success "Removed: $agent"
            ((removed++))
        fi
    done

    echo ""
    echo -e "${GREEN}✓ Removed $removed agents${NC}"
}

# Parse arguments
DIVISION=""
DRY_RUN=false
CMD="install"

while [[ $# -gt 0 ]]; do
    case $1 in
        --division)
            DIVISION="$2"
            shift 2
            ;;
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --list)
            CMD="list"
            shift
            ;;
        --uninstall)
            CMD="uninstall"
            shift
            ;;
        -h|--help)
            print_header
            usage
            exit 0
            ;;
        *)
            print_error "Unknown option: $1"
            usage
            exit 1
            ;;
    esac
done

# Validate division if specified
if [ -n "$DIVISION" ]; then
    valid_divisions=("platform" "reliability" "observability" "security" "specialized")
    valid=false
    for d in "${valid_divisions[@]}"; do
        if [ "$d" = "$DIVISION" ]; then
            valid=true
            break
        fi
    done
    if [ "$valid" = "false" ]; then
        print_error "Invalid division: $DIVISION"
        echo "Valid divisions: platform, reliability, observability, security, specialized"
        exit 1
    fi
fi

print_header

case "$CMD" in
    list)
        list_agents
        ;;
    uninstall)
        uninstall_agents
        ;;
    install)
        install_agents "$DIVISION" "$DRY_RUN"
        ;;
esac
