# Token Bar — Claude Code plugin

Barra de uso de contexto/tokens (0-100%) na statusline do Claude Code.

```
Opus [█████████░░░░░░░░░░░] 47% 200k
```

- Lê `context_window.used_percentage` (já calculado pelo Claude Code).
- Cor por faixa: 🟢 verde <70% · 🟡 amarelo 70-89% · 🔴 vermelho ≥90%.
- Mostra modelo + % + tamanho da janela (200k / 1M).

## Requisitos

- [`jq`](https://jqlang.github.io/jq/) (`brew install jq` / `apt install jq`).

## Instalar

```
/plugin marketplace add <seu-usuario>/cc-token-bar
/plugin install token-bar@cc-token-bar
```

Reinicie o Claude Code. A barra aparece no rodapé.

> Statusline executa shell — exige workspace confiável.

## Customizar

Edite `plugins/token-bar/bin/statusline.sh`:

- `width=20` — largura da barra.
- Faixas de cor — limiares `90` / `70`.

## Desinstalar

```
/plugin uninstall token-bar@cc-token-bar
```

## Licença

MIT
