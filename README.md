# Token Bar — Claude Code plugin

Barra de uso de contexto/tokens (0-100%) na statusline do Claude Code.

```
Opus [█████████░░░░░░░░░░░] 47% 200k
```

- Lê `context_window.used_percentage` (já calculado pelo Claude Code).
- Cor por faixa: 🟢 verde <70% · 🟡 amarelo 70-89% · 🔴 vermelho ≥90%.
- Mostra modelo + % + tamanho da janela (200k / 1M).

## Requisitos

Nenhum. Parsing em bash puro — sem dependências externas. Funciona em macOS, Linux e WSL.

## Instalar

```
/plugin marketplace add EstevamBruno/cc-token-bar
/plugin install token-bar@cc-token-bar
```

**Reinicie o Claude Code uma vez** após instalar.

> Plugins do Claude Code não podem registrar um `statusLine` diretamente. Por
> isso o plugin usa um hook `SessionStart` que injeta a config no seu
> `~/.claude/settings.json` no primeiro start (idempotente; não sobrescreve um
> `statusLine` que você já tenha). A barra aparece a partir do start seguinte.

Statusline executa shell — exige workspace confiável.

### Instalação manual (alternativa)

Se preferir não usar o hook, adicione você mesmo ao `~/.claude/settings.json`,
apontando para o `statusline.sh` instalado pelo plugin:

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash /caminho/para/cc-token-bar/plugins/token-bar/bin/statusline.sh"
  }
}
```

## Customizar

Edite `plugins/token-bar/bin/statusline.sh`:

- `width=20` — largura da barra.
- Faixas de cor — limiares `90` / `70`.

## Desinstalar

```
/plugin uninstall token-bar@cc-token-bar
```

Remova também o bloco `statusLine` do seu `~/.claude/settings.json` (o hook não
o remove automaticamente).

## Licença

MIT
