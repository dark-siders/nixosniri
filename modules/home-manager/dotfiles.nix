{ config, lib, ... }:

let
  # Путь к клону репозитория (поправь, если лежит не в ~/nixosniri)
  repo = "${config.home.homeDirectory}/nixosniri";
in
{
  # ── Niri ──────────────────────────────────────────────
  xdg.configFile."niri".source =
    config.lib.file.mkOutOfStoreSymlink "${repo}/niri/.config/niri";

  # ── Rofi ──────────────────────────────────────────────
  xdg.configFile."rofi".source =
    config.lib.file.mkOutOfStoreSymlink "${repo}/rofi/.config/rofi";

  # ── Starship ──────────────────────────────────────────
  xdg.configFile."starship".source =
    config.lib.file.mkOutOfStoreSymlink "${repo}/starship/.config/starship";

  # ── Matugen ───────────────────────────────────────────
  # xdg.configFile."matugen".source =
  #   config.lib.file.mkOutOfStoreSymlink "${repo}/matugen/.config/matugen";

  # ── Noctalia ────────────────────────────
  xdg.configFile."noctalia".source =
    config.lib.file.mkOutOfStoreSymlink "${repo}/noctalia/.config/noctalia";
}
