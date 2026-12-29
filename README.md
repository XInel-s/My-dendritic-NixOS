# My Dendritic NixOS

Minha configuração NixOS com flakes, no padrão dendrítico (flake-parts + import-tree).

![screenshot](assets/screenshot.png)

## O que tem aqui

- **Compositor:** river-classic
- **Barra e launcher:** Waybar e bemenu
- **Terminal e shell:** foot e fish
- **Arquivos e editor:** Yazi e Neovim
- **Jogos:** Steam

## Estrutura

Os módulos ficam em `modules/`, separados por assunto:

| Pasta | Conteúdo |
|---|---|
| `core` | base do sistema |
| `hardware` | discos e dispositivos |
| `desktop` | river, barra e launcher |
| `terminal`, `shell` | foot e fish |
| `files`, `editors` | gerenciador de arquivos e editores |
| `dev`, `gaming`, `apps` | ferramentas, jogos e programas |

## Como usar

```bash
git clone https://github.com/XInel-s/My-dendritic-NixOS.git
cd My-dendritic-NixOS
sudo nixos-rebuild switch --flake .#nixos
```

> **Atenção:** antes de aplicar, troque o `hardware-configuration.nix`, os discos, o usuário e os monitores pelos seus. A config foi feita para a minha máquina.
