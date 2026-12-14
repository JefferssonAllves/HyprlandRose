#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if (( EUID == 0 )); then
    echo 'Execute como o usuário que vai usar o Hyprland, sem sudo.' >&2
    exit 1
fi
if [[ ${XDG_CONFIG_HOME:-$HOME/.config} != "$HOME/.config" ]]; then
    echo 'Esta configuração usa ~/.config. Execute com XDG_CONFIG_HOME padrão.' >&2
    exit 1
fi

state_dir=${XDG_STATE_HOME:-$HOME/.local/state}
mkdir -p "$state_dir/hypr-rose"
backup=$(mktemp -d "$state_dir/hypr-rose/backup.XXXXXXXX")
trap 'echo "Backup dos arquivos substituídos: $backup"' EXIT

for tree in config state; do
    destination="$HOME/.config"
    [[ $tree != state ]] || destination=$state_dir
    while IFS= read -r -d '' source; do
        relative=${source#*/}
        target="$destination/$relative"
        if [[ -e $target || -L $target ]]; then
            mkdir -p -- "$backup/$(dirname -- "$source")"
            cp -a --remove-destination -- "$target" "$backup/$source"
        fi
        install -D -m 0644 -- "$source" "$target"
    done < <(find "$tree" -type f -print0)
done

for dependency in Hyprland noctalia luciole hyprlock swaybg wpctl brightnessctl playerctl; do
    command -v "$dependency" >/dev/null || printf 'Dependência ausente: %s\n' "$dependency"
done
if ! command -v hyprpm >/dev/null; then
    echo 'Para os botões das janelas, instale o Hyprbars conforme o README.'
fi
echo 'Para as pastas rosas no Luciole, selecione os ícones Breeze conforme o README.'
echo 'Rolagem invertida no mouse e no touchpad: para cima desce, para baixo sobe.'
echo 'Pressione e solte Super para abrir ou fechar o lançador.'
echo 'Configuração instalada. Entre no Hyprland para usar o perfil.'
