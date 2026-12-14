#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
project=$PWD

if (( EUID == 0 )) || ! command -v pacman >/dev/null; then
    echo 'Execute como usuário normal no CachyOS ou Arch Linux.' >&2
    exit 1
fi
if [[ $(uname -m) != x86_64 ]]; then
    echo 'O pacote do Arduino IDE 2 usado aqui é para x86_64.' >&2
    exit 1
fi
if [[ -z ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
    echo 'Execute dentro de uma sessão Hyprland para habilitar os plugins.' >&2
    exit 1
fi

sudo pacman -Syu --needed hyprland hyprpm xorg-xwayland noctalia luciole hyprlock swaybg \
    wireplumber brightnessctl playerctl xdg-desktop-portal-hyprland \
    breeze-icons gsettings-desktop-schemas ttf-nunito ttf-liberation noto-fonts \
    noto-fonts-emoji base-devel git less cmake ninja meson cpio hyprland-protocols \
    qt6-base qt6-declarative layer-shell-qt unzip nlohmann-json

cache_dir=${XDG_CACHE_HOME:-$HOME/.cache}
mkdir -p -- "$cache_dir"
work=$(mktemp -d "$cache_dir/hypr-rose-setup.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
for package in google-chrome arduino-ide-bin; do
    if pacman -Q "$package" >/dev/null 2>&1; then
        continue
    fi
    git clone -- "https://aur.archlinux.org/$package.git" "$work/$package"
    (
        cd -- "$work/$package"
        printf '\nRevise os arquivos do pacote AUR %s. Pressione q para sair do visualizador.\n' "$package"
        git --no-pager ls-files
        less -- PKGBUILD
        makepkg --syncdeps --install
    )
done

git clone -- https://github.com/nosliwsirhc/winsnap.git "$work/winsnap"
git -C "$work/winsnap" checkout --detach efbd077f27d76897f0653150bf83bc15987d561c
git -C "$work/winsnap" apply --unidiff-zero "$project/patches/winsnap.patch"
cmake -S "$work/winsnap" -B "$work/build" -G Ninja
cmake --build "$work/build" --target winsnap winsnap-hypr --parallel 3

hyprpm update
if ! hyprpm list | grep -F 'hyprbars' >/dev/null; then
    hyprpm add https://github.com/hyprwm/hyprland-plugins
fi
hyprpm enable hyprbars

install -D -m 0755 "$work/build/winsnap" "$HOME/.local/bin/winsnap.new"
mv -f -- "$HOME/.local/bin/winsnap.new" "$HOME/.local/bin/winsnap"
install -D -m 0755 "$work/build/winsnap-hypr.so" "$HOME/.local/lib/winsnap/winsnap-hypr.so.new"
mv -f -- "$HOME/.local/lib/winsnap/winsnap-hypr.so.new" "$HOME/.local/lib/winsnap/winsnap-hypr.so"
./install.sh
gsettings set org.gnome.desktop.interface icon-theme breeze
fc-cache -f
echo 'Saia da sessão e entre novamente para carregar o perfil e os plugins atualizados.'
