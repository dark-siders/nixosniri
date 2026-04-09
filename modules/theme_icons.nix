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

};

services.xserver.enable = true;


} ## end Config File
