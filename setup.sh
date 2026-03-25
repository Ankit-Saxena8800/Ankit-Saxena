#!/bin/bash

set -e

BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

ok()   { echo -e "${GREEN}✓${NC} $1"; }
warn() { echo -e "${YELLOW}⚠${NC}  $1"; }
fail() { echo -e "${RED}✗${NC} $1"; exit 1; }
header() { echo -e "\n${BOLD}$1${NC}"; }

echo ""
echo -e "${BOLD}STAGE Playbook Setup${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Pick your project:"
echo "  [A] All Projects"
echo "  [1] Mobile App"
echo "  [2] Express Backend"
echo "  [3] Nest Backend"
echo "  [4] STAGE Web App"
echo ""
read -r -p "Choice: " CHOICE

case "$CHOICE" in
  A|a) PROJECTS="mobile express nest web" ;;
  1)   PROJECTS="mobile" ;;
  2)   PROJECTS="express" ;;
  3)   PROJECTS="nest" ;;
  4)   PROJECTS="web" ;;
  *)   fail "Invalid choice" ;;
esac

# ── Core tools ─────────────────────────────────────────────────────────────

header "Core tools"

if ! command -v brew &>/dev/null; then
  warn "Homebrew not found — installing..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
ok "Homebrew"

if ! command -v node &>/dev/null; then
  warn "Node.js not found — installing via nvm..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
  export NVM_DIR="$HOME/.nvm"
  # shellcheck source=/dev/null
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  nvm install --lts
fi
ok "Node.js $(node -v)"

if ! command -v git &>/dev/null; then
  brew install git
fi
ok "Git $(git --version | awk '{print $3}')"

# ── Mobile App ─────────────────────────────────────────────────────────────

setup_mobile() {
  header "Mobile App"

  # JDK 17
  if /usr/libexec/java_home -v 17 &>/dev/null 2>&1; then
    ok "JDK 17 installed"
  else
    warn "JDK 17 not found — installing..."
    brew install --cask temurin@17
    ok "JDK 17 installed"
  fi

  export JAVA_HOME=$(/usr/libexec/java_home -v 17)
  SHELL_RC="$HOME/.zshrc"
  if ! grep -q "JAVA_HOME" "$SHELL_RC" 2>/dev/null; then
    echo 'export JAVA_HOME=$(/usr/libexec/java_home -v 17)' >> "$SHELL_RC"
    echo 'export PATH="$JAVA_HOME/bin:$PATH"' >> "$SHELL_RC"
  fi

  # Android Studio
  if [ -d "/Applications/Android Studio.app" ]; then
    ok "Android Studio installed"
  else
    warn "Android Studio not found — installing..."
    brew install --cask android-studio
    ok "Android Studio installed"
  fi

  # Android SDK env
  if ! grep -q "ANDROID_HOME" "$HOME/.zshrc" 2>/dev/null; then
    {
      echo 'export ANDROID_HOME="$HOME/Library/Android/sdk"'
      echo 'export PATH="$ANDROID_HOME/emulator:$ANDROID_HOME/tools:$ANDROID_HOME/tools/bin:$ANDROID_HOME/platform-tools:$PATH"'
    } >> "$HOME/.zshrc"
  fi
  ok "Android SDK paths configured"

  # React Native CLI
  if ! command -v react-native &>/dev/null; then
    npm install -g react-native-cli
  fi
  ok "React Native CLI"
}

# ── Express Backend ─────────────────────────────────────────────────────────

setup_express() {
  header "Express Backend"

  if ! command -v pnpm &>/dev/null; then
    npm install -g pnpm
  fi
  ok "pnpm $(pnpm -v)"
}

# ── Nest Backend ────────────────────────────────────────────────────────────

setup_nest() {
  header "Nest Backend"

  if ! command -v pnpm &>/dev/null; then
    npm install -g pnpm
  fi
  ok "pnpm $(pnpm -v)"

  if ! command -v nest &>/dev/null; then
    npm install -g @nestjs/cli
  fi
  ok "NestJS CLI $(nest -v)"
}

# ── STAGE Web App ───────────────────────────────────────────────────────────

setup_web() {
  header "STAGE Web App"

  if ! command -v pnpm &>/dev/null; then
    npm install -g pnpm
  fi
  ok "pnpm $(pnpm -v)"
}

# ── Run selected setups ─────────────────────────────────────────────────────

for p in $PROJECTS; do
  case "$p" in
    mobile)  setup_mobile ;;
    express) setup_express ;;
    nest)    setup_nest ;;
    web)     setup_web ;;
  esac
done

# ── Claude Code + GSTACK ────────────────────────────────────────────────────

header "Claude Code + GSTACK"

if ! command -v claude &>/dev/null; then
  warn "Claude Code not found — installing..."
  npm install -g @anthropic-ai/claude-code
fi
ok "Claude Code $(claude --version 2>/dev/null | head -1)"

# Copy playbook skills into the current project if we're inside one
SKILLS_SRC="$(cd "$(dirname "$0")" && pwd)/.claude/commands"
if [ -f "package.json" ] && [ -d "$SKILLS_SRC" ]; then
  mkdir -p .claude/commands
  cp "$SKILLS_SRC"/*.md .claude/commands/
  ok "GSTACK skills installed → .claude/commands/"
fi

# ── Done ────────────────────────────────────────────────────────────────────

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BOLD}All done. Start using skills:${NC}"
echo "  /review   — adversarial code review"
echo "  /qa       — pre-merge QA checklist"
echo "  /ship     — pre-ship validation + PR"
echo ""
