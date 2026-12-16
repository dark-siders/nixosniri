{ config, lib, ... }:

let
  cfg = config.my.dotfiles;
in
{
  options.my.dotfiles = {
    enable = lib.mkEnableOption "Out-of-store symlinks for niri/rofi/noctalia/starship configs";

    repoPath = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/nixosniri";
      example = "/home/user/src/nixosniri";
      description = ''
        Абсолютный путь к клонированному репозиторию.
        Используется для mkOutOfStoreSymlink, что позволяет вручную редактировать конфигурации,
        сохраняя при этом Git в качестве источника истины.
        '';
    };
  };

  config = lib.mkIf cfg.enable {
    # ── Niri ──────────────────────────────────────────────
    xdg.configFile."niri".source =
      config.lib.file.mkOutOfStoreSymlink "${cfg.repoPath}/niri/.config/niri";

    # ── Rofi ──────────────────────────────────────────────
    xdg.configFile."rofi".source =
      config.lib.file.mkOutOfStoreSymlink "${cfg.repoPath}/rofi/.config/rofi";

    # ── Starship ──────────────────────────────────────────
    xdg.configFile."starship".source =
      config.lib.file.mkOutOfStoreSymlink "${cfg.repoPath}/starship/.config/starship";

    # # ── Noctalia ──────────────────────────────────────────
    # xdg.configFile."noctalia".source =
    #   config.lib.file.mkOutOfStoreSymlink "${cfg.repoPath}/noctalia/.config/noctalia";

    # GUI overrides (settings.toml) live in the repo as well; Noctalia
    # writes through the symlink.
    # home.file.".local/state/noctalia/settings.toml".source =
    #   config.lib.file.mkOutOfStoreSymlink
    #     "${cfg.repoPath}/noctalia/.config/noctalia/.state/settings.toml";

    # ── JES ──────────────────────────────────────────────
    xdg.configFile."JES".source =
      config.lib.file.mkOutOfStoreSymlink "${cfg.repoPath}/JES/.config/JES";


     };
}
