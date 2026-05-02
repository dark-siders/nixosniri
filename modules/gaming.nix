{config, pkgs, inputs, ...}:

{

#Настройки для стима
programs.steam.enable = true;
programs.steam.gamescopeSession.enable =  true;
programs.steam.package = pkgs.steam.override {
  extraPkgs = pkgs: with pkgs; [ libdrm wayland ];
};
programs.gamemode.enable=true;
programs.gamescope.enable = true;
###Port Proton ###
environment.systemPackages = with pkgs; [
mangohud
protonup-ng
];


}
