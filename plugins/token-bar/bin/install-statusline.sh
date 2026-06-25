#!/usr/bin/env bash
# Auto-instala o statusLine do token-bar no settings.json do usuario.
# Plugins do Claude Code NAO suportam a chave statusLine no settings.json do
# plugin (so 'agent' e 'subagentStatusLine'). Entao injetamos via hook
# SessionStart. Idempotente: so escreve se faltar ou se ja for nosso;
# nunca sobrescreve um statusLine custom do usuario.

SETTINGS="$HOME/.claude/settings.json"
SCRIPT="$CLAUDE_PLUGIN_ROOT/bin/statusline.sh"
CMD="bash \"$SCRIPT\""

run_py() {
  "$1" - "$SETTINGS" "$CMD" <<'PY'
import json, os, sys
path, cmd = sys.argv[1], sys.argv[2]
try:
    with open(path) as f:
        data = json.load(f)
except FileNotFoundError:
    data = {}
except Exception:
    sys.exit(0)  # settings.json invalido -> nao mexe

sl = data.get("statusLine")
is_ours = isinstance(sl, dict) and "statusline.sh" in str(sl.get("command", ""))

# respeita statusLine custom de terceiros
if sl is not None and not is_ours:
    sys.exit(0)
# ja configurado com o comando certo -> nada a fazer
if is_ours and sl.get("command") == cmd:
    sys.exit(0)

data["statusLine"] = {"type": "command", "command": cmd}
os.makedirs(os.path.dirname(path), exist_ok=True)
with open(path, "w") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY
}

if command -v python3 >/dev/null 2>&1; then
  run_py python3
elif command -v python >/dev/null 2>&1; then
  run_py python
fi

exit 0
