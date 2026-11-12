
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
  <a href="https://altlinux.space/dark-siders/nixosniri"><img src="https://img.shields.io/badge/Forgejo-altlinux.space-fabd2f?style=flat-square&logo=gitea&logoColor=white" alt="Репозиторий"></a>
  <a href="https://altlinux.space/dark-siders/nixosniri/src/branch/main/README_en.md"><img src="https://img.shields.io/badge/🇬🇧_English-blue?style=flat-square" alt="English"></a>
</p>

---

## Описание

Чистая установка **NixOS** (Minimal ISO). Система собрана вручную «по кирпичикам», без готового DE. Софт и настройки — декларативно через Nix / Home-Manager.

Конфиг **переносимый**: хосты описываются через `meta.nix`, подхватываются автоматически, GPU и диски включаются флагами — без правок `flake.nix` под каждую машину.

**Что упрощает перенос на другое железо:**
- новый хост = папка + `meta.nix` (flake править не нужно)
- `gpuType` — intel / amd / nvidia / vm
- `diskEnable` — свои диски или чужая разметка
- username / hostname / timezone / locale — в одном файле на хост

| | |
|---|---|
| **WM** | Niri (scrollable tiling) |
| **Theme** | Gruvbox Dark (Stylix) |
| **Bar / shell** | Noctalia |
| **Launcher** | Noctalia / Rofi |
| **Terminal** | Ghostty |
| **Init** | systemd + Nix |

Цвета бара берутся из обоев.

Автологин: `<Host>/default.nix`  
Ориентир: **UEFI**. GPU выбирается через `gpuType` в `meta.nix` (intel / amd / nvidia / vm).

> [!WARNING] NVIDIA — НЕ ТЕСТИРОВАЛОСЬ!
> Модуль `gpuType = "nvidia"` существует только как базовый шаблон.  
> На реальном NVIDIA-железе возможны проблемы (особенно Wayland + Niri).


Хосты определяются **автоматически** по папкам в `hosts/` с файлом `meta.nix`.

### Пример хоста
В репозитории есть готовый шаблон `hosts/templates/`:
 -  `diskEnable = false`
 - нейтральный `userName = "user"`
 - подробные комментарии в `meta.nix`


## PortProtonQt

**PortProtonQt** — современный GUI (PySide6) для запуска игр через PortProton,
Steam, Epic Games Store и GOG. Автор портировал его на Nix в отдельном
репозитории [portprotonqt-nix](https://altlinux.space/dark-siders/portprotonqt-nix)
и подключил сюда flake-входом.

- **Вход:** `portproton` в `flake.nix` (`git+https://altlinux.space/dark-siders/portprotonqt-nix`).
- **Модуль:** `modules/others/portproton.nix` — добавляет пакет в `environment.systemPackages` через `mkIf`.
- **Включение:** `portprotonEnable = true;` в `hosts/<name>/meta.nix` (по умолчанию `false`).


# Flatpak
- Flatpak приложения по-умолчанию отсутствуют, если они необходимы - Вносите списком в `modules/services/flatpak.nix`, а затем пересобирайте систему

---

## Быстрый старт

### 1. Клон

```bash
git clone https://altlinux.space/dark-siders/nixosniri && cd nixosniri
```

### 2. Username / hostname / GPU
-  Всё задаётся в `hosts/<name>/meta.nix`:
```nix
{
  hostName = "nixos";         # hostname
  userName = "darkside";       # имя пользователя
  gpuType = "intel";           # intel | amd | nvidia | vm
  role = "desktop";
  timeZone = "Europe/Moscow";
  defaultLocale = "ru_RU.UTF-8";
  diskEnable = true;           # false — своя разметка / чужой hardware
  system = "x86_64-linux";
  portprotonEnable = false;    # включить PortProtonQt (портированный на Nix) — по умолчанию false
}
```

### 3. Hardware

```
cd hosts/templates && sudo cp /etc/nixos/hardware-configuration.nix . && cd ../..
```
- Кастомные диски из репы включаются через diskEnable в meta.nix (по умолчанию true)
- На своей разметке поставь `diskEnable = false`
 
### 4. Сборка  

- Временно потребуется git, хотя бы через nix-shell (`nix-shell -p git`) :

`git add . && sudo nixos-rebuild switch --flake .#templates`

- Имя после `#` = имя папки в `hosts/`

### 5. Конфиги (dotfiles)

 - Symlink’и на репозиторий задаются в `modules/home-manager/dotfiles.nix` и появляются после switch.
 - Если это не так — укажи свой путь в `home.nix`:

```nix
my.dotfiles.repoPath = "/home/user/projects/nixosniri";
```
Проверка :

```
ls -la ~/.config/niri ~/.config/rofi ~/.config/noctalia
```

Перед первой установкой настоятельно ознакомьтесь с разделом [Troubleshooting](docs/troubleshooting.md), а также изучите : [Структуру проекта](docs/structure.md)

---

Maintained by darkside 🐾
