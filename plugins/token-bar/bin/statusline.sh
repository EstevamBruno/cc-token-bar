#!/usr/bin/env bash
# Token Bar — barra de uso de contexto/tokens 0-100% na statusline.
# Recebe JSON via stdin do Claude Code; imprime linha de status no stdout.
input=$(cat)

# jq ausente -> degrada sem quebrar a statusline
if ! command -v jq >/dev/null 2>&1; then
  printf "token-bar: instale jq"
  exit 0
fi

pct=$(echo "$input" | jq -r '.context_window.used_percentage // 0')
pct=${pct%.*}                      # trunca decimal
[ -z "$pct" ] && pct=0

model=$(echo "$input" | jq -r '.model.display_name // "?"')
size=$(echo "$input" | jq -r '.context_window.context_window_size // 0')

width=20                           # casas da barra
filled=$(( pct * width / 100 ))
[ "$filled" -gt "$width" ] && filled=$width
[ "$filled" -lt 0 ] && filled=0
empty=$(( width - filled ))

# cor por faixa
if   [ "$pct" -ge 90 ]; then color='\033[31m'   # vermelho
elif [ "$pct" -ge 70 ]; then color='\033[33m'   # amarelo
else                         color='\033[32m'   # verde
fi
reset='\033[0m'

bar=""
[ "$filled" -gt 0 ] && bar="$(printf '█%.0s' $(seq 1 "$filled"))"
[ "$empty" -gt 0 ]  && bar+="$(printf '░%.0s' $(seq 1 "$empty"))"

# tamanho janela legivel (200k / 1M)
if   [ "$size" -ge 1000000 ]; then win="1M"
elif [ "$size" -ge 1000 ];    then win="$(( size / 1000 ))k"
else win="$size"; fi

printf "%s ${color}[%s] %s%%${reset} %s" "$model" "$bar" "$pct" "$win"
