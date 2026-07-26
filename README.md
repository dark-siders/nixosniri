<p align="center">
  <img src="screens/nb.png" width="100%" alt="Laptop Station"> 
  <!-- <img src="screens/PC.jpg" width="45%" alt="Desktop Station"> -->
  <img src="screens/Rofi.png" width="45%" alt="Applications">
 </p>

<h1 align="center">❄️ NixOS + Niri Config ❄️</h1>

<p align="center">
  <img src="https://img.shields.io/badge/OS-NixOS_26.05-blue?logo=nixos&logoColor=white&style=flat-square" alt="NixOS Version">
  <img src="https://img.shields.io/badge/WM-Niri-orange?style=flat-square" alt="Niri">
  <img src="https://img.shields.io/badge/Theme-Gruvbox-red?style=flat-square" alt="Theme">
 <img src="https://img.shields.io/gitlab/last-commit/dark_siders/nixosniri?style=flat-square&color=fabd2f&logo=git&logoColor=white" alt="Last Commit">
  <!-- <img src="https://img.shields.io/gitlab/repo-size/dark_siders/nixosniri?style=flat-square&color=b16286" alt="Repo Size"> -->
  </p>

---

## 🖥️ Описание системы
Чистая установка **NixOS** (Minimal ISO). Система собрана вручную «по кирпичикам», без предустановленных DE. Весь софт и настройки управляются декларативно через конфиги.

* **WM:** Niri (Scrollable tiling window manager)
* **Theme:** Gruvbox Dark via Stylix
* **Init:** Systemd / Nix
* **BAR:** Noctalia
* **AppsLauncher:** Noctalia/Rofi
* **Terminal:** Ghostty
* **Цвета бара и терминала берутся из обоев**

## ⚙️ Управление системой
Все настройки логин-менеджера и сессий прописаны в основном конфиге. 

### Display Manager (SDDM)
Используется SDDM с поддержкой Wayland и настроенным автологином:

```nix
services.displayManager = {
  sddm = {
    enable = true;
    wayland.enable = true;
  };
  defaultSession = "niri";
  autoLogin = {
    enable = true;
    user = "darkside"; # Замените на свой username
  };
};

```


🚀 Быстрый старт (UEFI)

> Конфиг оптимизирован для систем с UEFI. Перед установкой убедитесь, что разделы размечены соответствующим образом.

1. Клонирование репозитория


git clone [https://gitlab.com/dark_siders/nixosniri](https://gitlab.com/dark_siders/nixosniri) && cd nixosniri


2.Сборка через Flakes (Recommended)

Для активации конкретной конфигурации (например, для ноутбука):
1.Закомментировать в `configuration.nix` модули с дисками
2.Собрать систему
```
sudo nixos-rebuild switch --flake .#darkside_nb

```
3. Применение конфигов
Для применения конфигов используйте скрипт stow_configs.sh

```
./stow_configs.sh

```

<p align="right"><i>Maintained by darkside 🐾</i></p>

