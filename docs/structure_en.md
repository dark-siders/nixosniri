# nixosniri Repository Structure

## Hosts

Hosts are detected **automatically**: any folder in `hosts/` containing a `meta.nix` becomes a flake configuration.

| Flake attr     | Directory            | GPU (meta)       | Purpose                         |
|----------------|----------------------|------------------|---------------------------------|
| `templates`    | `hosts/templates/`   | intel,amd,nvidia | Template (GPU selected in `meta.nix`) |

The flake attribute name = **folder name**.  
The system hostname is taken from `meta.hostName`.

### `meta.nix`

Every host has `hosts/<name>/meta.nix`:

```nix
{
  hostName = "darkside-nb";       # networking.hostName
  userName = "darkside";          # Home-Manager user
  gpuType = "intel";              # intel | amd | nvidia | vm
  role = "desktop";               # desktop | server | vm
  timeZone = "Europe/Moscow";
  defaultLocale = "ru_RU.UTF-8";
  diskEnable = true;              # false — foreign hardware / own partitioning
  system = "x86_64-linux";
  gitName = "Dark_Siders";        # Git user.name (placeholder in template)
  gitEmail = "dark_siders@noreply.gitlab.com"; # Git user.email
  portprotonEnable = false;       # enable PortProtonQt (disabled by default)
}
```

`flake.nix` reads this file and no longer requires manually adding a host.

## Host contents

hosts/<name>/
├── meta.nix
├── hardware-configuration.nix
├── default.nix              # imports host-specific modules
└── modules/                 # disk, gaming, pc_soft etc.

### General:
    - configuration.nix → modules/
    - Home-Manager: home.nix → modules/home-manager/

## GPU / drivers
- Drivers are selected via `gpuType` from `meta.nix`:

```
modules/gpu_drivers/
├── default.nix               # imports ./${gpuType}.nix
├── intel.nix
├── amd.nix
├── nvidia.nix           < **Experimental, not tested**
└── vm.nix
```
- To change GPU = edit a single line in `meta.nix`, no flake edits needed.

## Disks
- `hosts/*/modules/disk_*.nix` are wrapped in:
```nix
options.my.disk.enable = lib.mkEnableOption "...";
config = lib.mkIf config.my.disk.enable { ... };
```
- Enabled/disabled via `diskEnable` in `meta.nix` (not in the flake).

## DOTFILES
- `modules/home-manager/dotfiles.nix` creates out-of-store symlinks:
`~/.config/<app>  →  ~/nixosniri/<app>/.config/<app>`

`modules/home-manager/dotfiles.nix` creates out-of-store symlinks:

`~/.config/<app> → <repoPath>/<app>/.config/<app>`

By default `repoPath = ~/nixosniri`.

If you cloned the repository somewhere else — just set your own path in `home.nix`:

```nix
{
  my.dotfiles.enable = true;
  my.dotfiles.repoPath = "/home/your_user/path/to/nixosniri";
}
```

## PortProtonQt

A **PortProtonQt** GUI (PySide6) for PortProton/Steam/GOG ported to Nix by the author.
It is wired in as a separate flake input and, when enabled, lands in `environment.systemPackages`.

- **Package:** separate repository [portprotonqt-nix](https://gitlab.com/dark_siders/portprotonqt-nix) (`gitlab:dark_siders/portprotonqt-nix`).
- **Input:** `portproton` in `flake.nix`, `nixpkgs.follows = "nixpkgs"`.
- **Module:** `modules/others/portproton.nix` (imported from `modules/others/default.nix`):

```nix
{ lib, inputs, portprotonEnable, ... }:
{
  environment.systemPackages =
    lib.mkIf portprotonEnable [
      inputs.portproton.packages.x86_64-linux.portprotonqt
    ];
}
```

- **Enabling on a host:** `portprotonEnable = true;` in `hosts/<name>/meta.nix` (default is `false`), no flake edits needed.
- **Status:** enabled on `darkside_pc`, disabled on `darkside_nb` and in the `templates` template.
- **Local testing of package changes (before push):**

```bash
sudo nixos-rebuild switch --flake .#<host> \
  --override-input portproton ~/portprotonqt-nix
```

## System modules

| Directory            | Examples                              |
|----------------------|---------------------------------------|
| `modules/core`       | packages, fonts, user, locale         |
| `modules/desktop`    | niri, stylix, portals                 |
| `modules/hardware`   | sound, bluetooth, printers            |
| `modules/services`   | flatpak, virt, network helpers        |
| `modules/others`     | portproton, winbox, xbox etc.        |
| `modules/gpu_drivers`| intel / amd / nvidia / vm by `gpuType`|

## Adding a new host:
1. Use the prepared `hosts/templates` template or copy the template directory and give it your own name.
2. Copy hardware: `sudo cp /etc/nixos/hardware-configuration.nix hosts/templates/`
3. Edit the template `hosts/templates/meta.nix` to your preferences (hostname/username/timezone/locale):

```nix
{
  hostName = "newhost";
  userName = "darkside";
  gpuType = "amd";           # intel | amd | nvidia | vm
  role = "desktop";
  timeZone = "Europe/Moscow";
  defaultLocale = "ru_RU.UTF-8";
  diskEnable = false;        # usually false on foreign hardware
  system = "x86_64-linux";
  gitName = "user";          # Git user.name (placeholder)
  gitEmail = "user@test.com"; # Git user.email (placeholder)
  portprotonEnable = false; # enable PortProtonQt (disabled by default)
}
```
4. Connect your disks following the example of `hosts/templates/default.nix` if needed:
```nix
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    # ./modules/disks.nix   # if you need your own disks
  ];
}
```
5. Check and build:
```nix
nix flake show                    # templates should appear
sudo nixos-rebuild switch --flake .#templates
```
- `flake.nix` does not need to be edited — the host is picked up automatically.
