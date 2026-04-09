{config, pkgs, ...}:
{
    environment.systemPackages = with pkgs;  [
    gruvbox-dark-icons-gtk
    papirus-icon-theme
    orchis-theme
    ];


# programs.dconf.enable = true;
environment.variables = {
    GTK_ICONS_THEME = "Papirus";
    GTK_THEME = "Orchis-Dark";
    QT_QPA_PLATFORMTHEME = "gtk3";
    QT_STYLE_OVERRIDE = "adwaita-dark";

};

services.xserver.enable = true;


} ## end Config File
