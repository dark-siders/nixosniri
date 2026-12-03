
<p align="center">
  <img src="assets/screens/PC.png" width="100%" alt="Desktop Station">
  <img src="assets/screens/nb.png" width="45%" alt="Laptop Station">
  <img src="assets/screens/Rofi.png" width="45%" alt="Applications">
</p>

<h1 align="center">❄️ NixOS + Niri Config ❄️</h1>

<p align="center">
  <img src="https://img.shields.io/badge/OS-NixOS_26.11-blue?logo=nixos&logoColor=white&style=flat-square" alt="NixOS Version">
  <img src="https://img.shields.io/badge/WM-Niri-orange?style=flat-square" alt="Niri">
  <img src="https://img.shields.io/badge/Theme-Gruvbox-red?style=flat-square" alt="Theme">
  <a href="https://altlinux.space/dark-siders/nixosniri"><img src="https://img.shields.io/badge/Forgejo-altlinux.space-fabd2f?style=flat-square&logo=gitea&logoColor=white" alt="Repository"></a>
  <a href="https://altlinux.space/dark-siders/nixosniri/src/branch/main/README.md"><img src="https://img.shields.io/badge/🇷🇺_Русский-blue?style=flat-square" alt="Русский"></a>
</p>

---

## Overview

Clean **NixOS** installation (Minimal ISO). The system is built manually "brick by brick", without a ready-made DE. Software and settings are declared through Nix / Home-Manager.

The config is **portable**: hosts are described via `meta.nix` and picked up automatically; GPU and disks are enabled with flags — no need to edit `flake.nix` for each machine.

**What makes it easy to move to other hardware:**
- new host = folder + `meta.nix` (no editing of the flake required)
- `gpuType` — intel / amd / nvidia / vm
- `diskEnable` — your own disks or someone else's partitioning
- username / hostname / timezone / locale — in one file per host

| | |
|---|---|
| **WM** | Niri (scrollable tiling) |
| **Theme** | Gruvbox Dark (Stylix) |
| **Bar / shell** | Noctalia |
| **Launcher** | Noctalia / Rofi |
| **Terminal** | Ghostty |
| **Init** | systemd + Nix |

Bar colors are taken from the wallpaper.

Autologin: `<Host>/default.nix`  
Target: **UEFI**. GPU is selected via `gpuType` in `meta.nix` (intel / amd / nvidia / vm).

> [!WARNING] NVIDIA — NOT TESTED!
> The `gpuType = "nvidia"` module exists only as a basic template.  
> On real NVIDIA hardware there may be issues (especially Wayland + Niri).

Hosts are detected **automatically** by folders in `hosts/` containing a `meta.nix` file.

### Host example
There is a ready-made template in the repo at `hosts/templates/`:
 - `diskEnable = false`
 - neutral `userName = "user"`
 - detailed comments in `meta.nix`

## PortProtonQt

**PortProtonQt** — a modern GUI (PySide6) for launching games via PortProton,
Steam, Epic Games Store and GOG. The author ported it to Nix in a separate
repository [portprotonqt-nix](https://altlinux.space/dark-siders/portprotonqt-nix)
and wired it in as a flake input.

- **Input:** `portproton` in `flake.nix` (`git+https://altlinux.space/dark-siders/portprotonqt-nix`).
- **Module:** `modules/others/portproton.nix` — adds the package to `environment.systemPackages` via `mkIf`.
- **Enable:** `portprotonEnable = true;` in `hosts/<name>/meta.nix` (default is `false`).

# Flatpak
- Flatpak applications are absent by default; if you need them, add them to the list in `modules/services/flatpak.nix` and then rebuild the system.

---

## Quick Start

### 1. Clone

```bash
git clone https://altlinux.space/dark-siders/nixosniri && cd nixosniri
```

### 2. Username / hostname / GPU
- Everything is set in `hosts/<name>/meta.nix`:
```nix
{
  hostName = "nixos";         # hostname
  userName = "darkside";       # username
  gpuType = "intel";           # intel | amd | nvidia | vm
  role = "desktop";
  timeZone = "Europe/Moscow";
  defaultLocale = "ru_RU.UTF-8";
  diskEnable = true;           # false — your own partitioning / foreign hardware
  system = "x86_64-linux";
  portprotonEnable = false;    # enable PortProtonQt (ported to Nix) — default false
}
```

### 3. Hardware

```
cd hosts/templates && sudo cp /etc/nixos/hardware-configuration.nix . && cd ../..
```
- Custom disks from the repo are enabled via `diskEnable` in `meta.nix` (default true)
- On your own partitioning set `diskEnable = false`

### 4. Build

- You will temporarily need git, even just through nix-shell (`nix-shell -p git`):
```
git add . && sudo nixos-rebuild switch --flake .#templates
```

- The name after `#` = the folder name in `hosts/`

### 5. Configs (dotfiles)

 - Symlinks to the repo are set in `modules/home-manager/dotfiles.nix` and appear after the switch.
 - If that is not the case, set your own path in `home.nix`:

```nix
my.dotfiles.repoPath = "/home/user/projects/nixosniri";
```

Verify with:

```
ls -la ~/.config/niri ~/.config/rofi ~/.config/noctalia
```

Before the first installation, it is strongly recommended to read the [Troubleshooting](docs/troubleshooting_en.md) section, as well as the [Project Structure](docs/structure_en.md).

---

Maintained by darkside 🐾
