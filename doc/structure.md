# Структура репозитория nixosniri

## Хосты

| Flake attr     | Каталог              | Назначение        |
|----------------|----------------------|-------------------|
| `darkside_nb`  | `hosts/darkside_nb/` | Ноутбук (Intel)   |
| `darkside_pc`  | `hosts/darkside_pc/` | ПК (AMD + gaming) |

Общее:

- `configuration.nix` → `modules/`
- Home-Manager: `home.nix` → `modules/home-manager/`

## Диски

`hosts/*/disk_*.nix` (или `modules/disk_*.nix`) обернуты в:

```nix
options.my.disk.enable = lib.mkEnableOption "...";
config = lib.mkIf config.my.disk.enable { ... };
```

В flake.nix у хоста: diskEnable = true|false.

## Dotfiles

`modules/home-manager/dotfiles.nix` создаёт out-of-store symlink’и:

```
~/.config/<app>  →  ~/nixosniri/<app>/.config/<app>
```

Плюсы: правки руками, git остаётся источником правды, без stow, который использовался ранее.
Минус: путь клонов должен совпадать с `repo` в `dotfiles.nix` (по умолчанию ~/nixosniri).

## Модули system

| Каталог | Примеры |
|---------|---------|
| `modules/core` | packages, fonts, user, locale |
| `modules/desktop` | niri, stylix, portals |
| `modules/hardware` | sound, bluetooth, printers |
| `modules/services` | flatpak, virt, network helpers |
| `modules/others` | winbox, xbox и т.п. |

## Добавление нового хоста

1. `hosts/newhost/hardware-configuration.nix`
2. В `flake.nix`:

```
newhost = mkHost {
  hostname = "newhost";
  hostModules = [
    ./hosts/newhost/hardware-configuration.nix
  ];
  diskEnable = false;
};

```
3. `sudo nixos-rebuild switch --flake .#newhost`



