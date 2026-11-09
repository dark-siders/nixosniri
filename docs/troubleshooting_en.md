# Troubleshooting and problem solving:

## First build of the system takes a very long time
- Cause: On the first run, the Stylix module generates and compiles theme configurations for all applications from scratch, which creates high CPU and memory load.
- Solution: Just wait — subsequent builds will be faster. The build takes from 20 to 60 minutes, depending on the power of your hardware.

## Build crashes without obvious errors or due to Out-of-Memory (OOM)
- Cause: On weak configurations the build may crash due to insufficient RAM when building multiple components in parallel.
- Solution: Run the build with a limit on the number of parallel tasks and cores:

```
git add . && sudo nixos-rebuild switch --flake .#darkside_pc --max-jobs 1 --cores 3
```

- Substitute your host: `darkside_nb` / `darkside_pc` / another

## Build error `error (ignored): executing SQLite statement... file is not a database`
- Cause: The SQLite database where Nix caches flake evaluation results under root was not shut down cleanly (for example, due to a hard reboot of the computer/VM or power loss). The database file is corrupted, so Nix writes (ignored) — it just ignores the cache and recomputes everything from scratch every time.
- Solution: Just delete the corrupted cache file: `sudo rm -rf /root/.cache/nix && rm -rf ~/.cache/nix`, then run the build again.
  - If you run the build via nix-shell, also add `sudo rm -f /tmp/nix-eval-cache*` to the deletion, then rebuild the system.

## The graphical shell does not start on a Qemu/KVM virtual machine, hangs on tty
- Cause: no 3D/OpenGL or an incorrect video adapter.
- Solution:
  - Display: Spice, Listen Type = none
  - OpenGL = on (Auto)
  - Video model = Virtio, 3D acceleration = on
  - In the host's `meta.nix` set `gpuType = "vm";`

## Changing the repository location on the computer, if not in the home folder

> [!IMPORTANT]
> By default, the configuration files assume the repository is stored in the user's home directory. If the repository is elsewhere — set the path in `home.nix`:

```nix
my.dotfiles.repoPath = "/full/path/to/the/repository";
```

Then run `nixos-rebuild switch`.

## Host does not appear in `nix flake show`
- Cause: `meta.nix` is missing in the host's folder, or the folder is in the ignored list (`common`, `generated`).
- Solution: `hosts/<name>/` must contain a `meta.nix` file. The flake attribute name = the folder name.

## Error applying Home-manager user parameters
- Cause: Conflict of configuration files in `~/.config`

> [!INFO]
> During the build, a report is printed of which files are the cause of the complaints.
> Most often these are `~/.config/ghostty` or `~/.config/gtk-3.0` + `~/.config/gtk-4.0`

- Solution: Just delete the conflicting files `rm -rf ~/.config/ghostty;rm -rf ~/.config/gtk-3.0;rm -rf ~/.config/gtk-4.0` and rerun the system rebuild. On rebuild the files will be created again.

## No sound, PipeWire does not start (`Unit pipewire.service could not be found`)

- Cause: `~/.config/systemd/user/` still contains broken symlinks pointing to an old `/nix/store` path that has already been garbage-collected (for example `h6y56...-pipewire-1.6.6`). The user directory takes priority over `/etc/systemd/user`, so systemd sees a non-working unit and never starts the NixOS-provided one.
- Such links appear if you manually run `systemctl --user enable pipewire pipewire-pulse`: they point straight into `/nix/store`, and the weekly `nix.gc` (module `modules/core/autoclean.nix`) eventually deletes that path.
- Symptoms: no sound, `systemctl --user status pipewire` says `Unit pipewire.service could not be found`, and `wireplumber` is `inactive (dead)`.
- Diagnostics:

```
systemctl --user list-unit-files | grep -Ei 'pipewire|wireplumber'   # pipewire will be "bad"
journalctl --user -b | grep -i 'Failed to open.*pipewire'            # shows the ~/.config/systemd/user/... path
find ~/.config/systemd/user -xtype l                                  # list broken symlinks
```

- Solution: delete only the broken links (`-xtype l` = symlink whose target does not exist; valid home-manager links are not touched), reload the units and start them:

```
find ~/.config/systemd/user -xtype l -delete
systemctl --user daemon-reload
systemctl --user start pipewire.socket pipewire-pulse.socket
```

- If sound is back but silent — check that the speakers are not muted and set the volume:

```
wpctl status
wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.5
```

> [!WARNING]
> Do not enable PipeWire manually with `systemctl --user enable pipewire pipewire-pulse` — on NixOS this creates links into `/nix/store` that `nix.gc` later removes. The units are enabled declaratively via `services.pipewire` and land in `/etc/systemd/user` on rebuild.
