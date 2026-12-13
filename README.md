# Hypr Rose

Configuração independente para Hyprland, com Noctalia e Luciole. Inclui a paleta roxa e rosa, wallpaper, animações, efeitos de janela, barra, dock revelado pela borda inferior, seletor de janelas, atalhos de mídia e configuração do Luciole. O Luciole é o único aplicativo incluído no perfil. Os programas são instalados pelos canais da distribuição ou pelos projetos originais. O repositório contém somente configuração e recursos visuais.

## Instalação

1. Clone com `git clone https://github.com/JefferssonAllves/HyprlandRose.git` e entre com `cd HyprlandRose`.
2. Instale Hyprland com suporte a Lua, Noctalia e Luciole. O perfil foi extraído de Hyprland 0.57.2, Noctalia 5.7.0 e Luciole 1.0.0. Use os pacotes da sua distribuição ou as instruções dos projetos [Hyprland](https://hypr.land/), [Noctalia](https://noctalia.dev/) e [Luciole](https://github.com/noctalia-dev/luciole).
3. Para os recursos correspondentes, instale Hyprlock, swaybg (papel de parede), WirePlumber (volume), brightnessctl (brilho), playerctl (mídia), NetworkManager e BlueZ. Use a fonte Nunito para reproduzir a tipografia. O atalho de terminal usa Foot se ele já estiver instalado. Para as barras de título e pastas rosas, siga os comandos abaixo.
4. Na pasta deste projeto, execute `./install.sh` como seu usuário e entre em uma sessão Hyprland. Evite instalar sobre uma sessão em uso, pois alguns componentes monitoram alterações de configuração.

O instalador usa `~/.config` e guarda cópias dos arquivos substituídos no diretório de backup que ele imprime. Para desfazer, recoloque os arquivos do backup nos diretórios correspondentes e remova os que foram criados pela instalação. O Noctalia também lê outros arquivos TOML existentes em seu diretório de configuração, então um perfil anterior pode sobrepor alguns valores.

**Super+E** abre o Luciole. **Super+R** abre o lançador. **Alt+Tab** alterna janelas. **Print** abre a captura regional. Para tornar o Luciole padrão ao abrir pastas, execute `xdg-mime default dev.noctalia.luciole.desktop inode/directory`.

A configuração escolhe automaticamente o modo e a escala dos monitores. Os widgets de área de trabalho ficam em `config/noctalia/desktop-rose.toml` e foram posicionados para 1600×900 no HDMI-A-1. Se seu monitor tiver outro nome ou resolução, ajuste a saída e as posições nas configurações de widgets do Noctalia. O teclado está em ABNT e o idioma em português do Brasil, se a localidade estiver disponível.

O encaixe básico usa o recurso nativo do Hyprland. A prévia de encaixe do Winsnap e os plugins extras do Noctalia não fazem parte deste pacote.

## Botões das janelas e pastas rosas no CachyOS

Instale o gerenciador de plugins, as ferramentas de compilação e o tema de ícones.

```sh
sudo pacman -Syu --needed hyprpm base-devel git cmake meson ninja cpio hyprland-protocols breeze-icons gsettings-desktop-schemas
```

Dentro da sessão Hyprland, como seu usuário, habilite o Hyprbars oficial. O perfil define as três bolinhas e suas ações. Se o repositório de plugins já estiver cadastrado, pule o comando `hyprpm add`.

```sh
hyprpm update
hyprpm add https://github.com/hyprwm/hyprland-plugins
hyprpm enable hyprbars
hyprpm reload
hyprctl reload
```

Selecione o Breeze como tema de ícones do usuário. O Luciole usa a cor primária rosa do perfil para recolorir as pastas do Breeze. Esse comando também afeta outros aplicativos que usam o tema de ícones da sessão. Se o Luciole estiver aberto, feche e reabra.

```sh
gsettings set org.gnome.desktop.interface icon-theme breeze
```
