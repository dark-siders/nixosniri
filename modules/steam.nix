{config, pkgs, ...}:

{

#Настройки для стима
programs.steam.enable = true;
programs.steam.package = pkgs.steam.override {
  extraPkgs = pkgs: with pkgs; [ libdrm wayland ];
};
}
