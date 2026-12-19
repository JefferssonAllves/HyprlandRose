# Hypr Rose

Configuração independente para Hyprland, com Noctalia e Luciole. Inclui a paleta roxa e rosa, wallpaper, animações, efeitos de janela, barra, dock revelado pela borda inferior, seletor de janelas, atalhos de mídia e configuração do Luciole. O Luciole continua sendo o gerenciador de arquivos do perfil. O setup completo também instala Chrome e Arduino IDE 2. Os programas são instalados pelos canais da distribuição ou pelos projetos originais. O repositório contém somente configuração e recursos visuais.

## Atualizar no CachyOS

Em uma sessão Hyprland, rode os dois comandos dentro do clone existente.

```sh
git pull --ff-only
./setup.sh
```

Em um computador sem o clone, rode antes `git clone https://github.com/JefferssonAllves/HyprlandRose.git` e `cd HyprlandRose`. O setup é para CachyOS ou Arch x86_64. Ele instala os pacotes oficiais, revisa com você as receitas AUR do Chrome e do Arduino IDE 2 se estiverem ausentes, compila o Winsnap e habilita o Hyprbars. Pode pedir sua senha e confirmação ao instalar pacotes. Depois, saia e entre novamente no Hyprland para iniciar os componentes na versão atualizada.

O Chrome usa Wayland nativo e acompanha a escala do monitor. O Arduino IDE 2 usa XWayland porque o backend nativo de sua versão Electron pode travar ao iniciar no Hyprland. O perfil desativa a ampliação da imagem do XWayland para manter o desenho nítido. Se a interface do Arduino ficar pequena em uma tela HiDPI, aumente o zoom no menu View. O perfil instala Noto e Liberation, mantém suavização de texto e desativa renderização RGB por subpixel para funcionar também com painéis rotacionados. O Chrome usa a edição oficial para Linux. Tema, conta, extensões e favoritos podem ser sincronizados pelo próprio Chrome.

O instalador faz backup dos arquivos de configuração substituídos e o setup seleciona Breeze no tema de ícones da sessão. O comando `./install.sh` continua disponível para quem só quer copiar o perfil sem instalar pacotes. O pacote do Arduino IDE não configura acesso a placas seriais.

## Controles do perfil

- A rolagem vem invertida apenas no touchpad. No touchpad, rolar para cima desce a página e rolar para baixo sobe. O mouse usa a direção padrão.
- Pressione e solte **Super** para abrir o lançador. Repita para fechar. Os atalhos com **Super + outra tecla** funcionam separadamente.
- **Super + L** bloqueia a sessão com o Hyprlock. A tela usa o papel de parede Rose escurecido e desfocado, relógio central com a fonte Nunito, data em português e campo de senha rosa e lilás. A data por extenso usa a localidade `pt_BR.UTF-8`.
- **Alt + Tab** passa para a próxima janela e **Alt + Shift + Tab** volta na mesma ordem. O atalho prioriza a área de trabalho atual e usa o foco do Hyprland sem abrir um painel. Os cantos superiores não abrem o lançador nem o seletor do Noctalia automaticamente.
- Ao soltar uma janela flutuante, o Winsnap mantém a borda inferior e o título dentro da área útil do monitor. A janela mantém o tamanho se couber na tela.
- Ao fechar uma janela flutuante em tamanho normal, o perfil guarda a largura e a altura por aplicativo. A próxima janela recupera essas dimensões dentro da área útil do monitor. O histórico fica em `~/.local/state/hypr-rose/window-sizes.tsv` e continua disponível após sair da sessão. Janelas fechadas maximizadas reabrem maximizadas e preservam o último tamanho normal salvo. O modo de tela cheia (F11) não é gravado.

## Instalação

1. Clone com `git clone https://github.com/JefferssonAllves/HyprlandRose.git` e entre com `cd HyprlandRose`.
2. Instale Hyprland com suporte a Lua, Noctalia e Luciole. O perfil foi extraído de Hyprland 0.57.2, Noctalia 5.7.0 e Luciole 1.0.0. Use os pacotes da sua distribuição ou as instruções dos projetos [Hyprland](https://hypr.land/), [Noctalia](https://noctalia.dev/) e [Luciole](https://github.com/noctalia-dev/luciole).
3. Para os recursos correspondentes, instale Hyprlock, swaybg (papel de parede), WirePlumber (volume), brightnessctl (brilho), playerctl (mídia), NetworkManager e BlueZ. Use a fonte Nunito para reproduzir a tipografia. O atalho de terminal usa Foot se ele já estiver instalado. Para as barras de título e pastas rosas, siga os comandos abaixo.
4. Na pasta deste projeto, execute `./install.sh` como seu usuário e entre em uma sessão Hyprland. Evite instalar sobre uma sessão em uso, pois alguns componentes monitoram alterações de configuração.

O instalador usa `~/.config` e guarda cópias dos arquivos substituídos no diretório de backup que ele imprime. Para desfazer, recoloque os arquivos do backup nos diretórios correspondentes e remova os que foram criados pela instalação. O Noctalia também lê outros arquivos TOML existentes em seu diretório de configuração, então um perfil anterior pode sobrepor alguns valores.

**Super+E** abre o Luciole. **Super+R** abre o lançador. **Alt+Tab** alterna janelas. **Print** abre a captura regional. Para tornar o Luciole padrão ao abrir pastas, execute `xdg-mime default dev.noctalia.luciole.desktop inode/directory`.

A configuração escolhe automaticamente o modo e a escala dos monitores. Os widgets de área de trabalho ficam em `config/noctalia/desktop-rose.toml` e foram posicionados para 1600×900 no HDMI-A-1. Se seu monitor tiver outro nome ou resolução, ajuste a saída e as posições nas configurações de widgets do Noctalia. O teclado está em ABNT e o idioma em português do Brasil, se a localidade estiver disponível.

O encaixe básico usa o recurso nativo do Hyprland. O setup completo instala a prévia e o encaixe por bordas do Winsnap, com suporte à geometria de cada monitor. Os plugins extras do Noctalia são separados.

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

## Validação

Google Chrome 159 abriu uma página de teste em Wayland nativo e Arduino IDE 2.3.11 abriu um sketch de teste em XWayland com ampliação do compositor desativada. Foram conferidos o texto com acentos e a interface do editor no monitor físico em escala 1×. A instalação de configuração foi exercitada em um diretório de usuário temporário, incluindo backup na segunda execução. O arraste com Winsnap tem testes de saída ultrawide, monitor vertical com escala fracionária e lacunas entre monitores. A renderização dos dois aplicativos em outro monitor físico HiDPI ainda precisa ser conferida.

Na sessão Hyprland, foi confirmada a rolagem invertida apenas no touchpad. Eventos de teclado testaram abrir e fechar o lançador com Super e o uso de Super em combinação. Terminal e Chrome foram fechados em 820×530 e reabertos nesse tamanho depois de recarregar a configuração. O Chrome foi reaberto em outro perfil temporário para separar o teste da restauração do próprio navegador.

O limite inferior passou no monitor físico: uma janela solta além da borda voltou para a área útil sem mudar de tamanho, e arrastar ao topo continuou maximizando.

Chrome e Brave foram fechados maximizados e reabriram maximizados após recarregar o compositor. O teste de tamanho normal de 820×530 também passou nos dois navegadores, abrindo um perfil temporário novo na reabertura para testar a restauração do Hyprland.

A troca por teclado foi conferida com três janelas normais, maximizadas e em tela cheia. Passar pelos cantos superiores não abriu painel após a correção. Abrir outra janela deixou a posição das janelas existentes intacta. Os testes de lançador, tamanho do Brave e encaixe vertical passaram novamente.

A tela de bloqueio foi renderizada com Hyprlock 0.9.7 em uma sessão Hyprland aninhada de 1280×720 e de 600×760. O protocolo de bloqueio foi confirmado na sessão de teste. O teste visual não usou a senha do usuário.

Quando outra janela assume o estado maximizado nativo do Hyprland, a janela anterior conserva a área ocupada na tela e pode voltar ao tamanho normal pelo botão de maximizar ou Super + seta para baixo. O teste com duas janelas confirmou a preservação da área ao trocar de foco e maximizar a segunda, além da restauração das dimensões iniciais por comando explícito.
