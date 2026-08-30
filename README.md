<p align="center">
  <img src="assets/screens/PC.png" width="100%" alt="Desktop Station">
  <img src="assets/screens/nb.png" width="45%" alt="Laptop Station">
  <img src="assets/screens/Rofi.png" width="45%" alt="Applications">
</p>

<h1 align="center">❄️ NixOS + Niri Config ❄️</h1>

<p align="center">
  <img src="https://img.shields.io/badge/OS-NixOS_26.05-blue?logo=nixos&logoColor=white&style=flat-square" alt="NixOS Version">
  <img src="https://img.shields.io/badge/WM-Niri-orange?style=flat-square" alt="Niri">
  <img src="https://img.shields.io/badge/Theme-Gruvbox-red?style=flat-square" alt="Theme">
  <img src="https://img.shields.io/gitlab/last-commit/dark_siders/nixosniri?style=flat-square&color=fabd2f&logo=git&logoColor=white" alt="Last Commit">
</p>

---

## Описание

Чистая установка **NixOS** (Minimal ISO). Система собрана вручную «по кирпичикам», без готового DE. Софт и настройки — декларативно через Nix / Home-Manager.

| | |
|---|---|
| **WM** | Niri (scrollable tiling) |
| **Theme** | Gruvbox Dark (Stylix) |
| **Bar / shell** | Noctalia |
| **Launcher** | Noctalia / Rofi |
| **Terminal** | Ghostty |
| **Init** | systemd + Nix |

 * Цвета бара берутся из обоев.

Автологин: `modules/core/userset.nix` 
> Ориентир: **UEFI**. Профиль ПК заточен под **AMD**; ноутбук — отдельный хост с Intel.

---

## Быстрый старт

### 1. Клон

```bash
git clone https://gitlab.com/dark_siders/nixosniri && cd nixosniri

```
### 2. Username

В flake.nix (раздел outputs):
```
username = "darkside";  # Имя пользователя меняется только тут
```
* При необходимости сменить hostname устройства на свой (по умолчанию - darkside-pc - PC / darkside-nb - Ноутбук)

### 3. Hardware

# Ноутбук
```
cd hosts/darkside_nb && sudo cp /etc/nixos/hardware-configuration.nix . && cd ../..
```


# ПК
```
cd hosts/darkside_pc && sudo cp /etc/nixos/hardware-configuration.nix . && cd ../..
```

Кастомные диски из репы включены по умолчанию. На своей разметке в flake.nix у хоста укажи `diskEnable = false`.

### 4. Сборка ( Временно потребуется git, хотя бы через nix-shell)

`git add . && sudo nixos-rebuild switch --flake .#darkside_nb`   # ноутбук
`git add . && sudo nixos-rebuild switch --flake .#darkside_pc`   # ПК

### 5. Конфиги (dotfiles)

Symlink’и на репозиторий задаются в modules/home-manager/dotfiles.nix и появляются после switch.
Проверка :

```
ls -la ~/.config/niri ~/.config/rofi ~/.config/noctalia
```

Перед первой установкой ознакомьтесь с разделом [Troubleshoting](docs/troubleshooting.md)

Подробнее о дереве модулей: [docs/structure.md](docs/structure.md)

Maintained by darkside 🐾
