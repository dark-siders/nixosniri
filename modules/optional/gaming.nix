{ pkgs, ... }:
{
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    package = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [ libdrm wayland ];
    };
  };

  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  environment.systemPackages = with pkgs; [
    mangohud
    protonup-ng
    lutris
    heroic
    # linuxKernel.packages.linux_zen.xone  # если нужно
  ];
}
