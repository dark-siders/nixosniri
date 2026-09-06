{config, pkgs, inputs, ...}:
{

environment.systemPackages = with pkgs; [
niri 
noctalia-shell
rofi
firefox
nautilus
dconf-editor
gnome-disk-utility
gnome-themes-extra
gtk4
grim
gsettings-desktop-schemas
slurp
wl-clipboard
cliphist 
wdisplays
swayidle
caffeine-ng
power-profiles-daemon
nwg-look 
adw-gtk3
gnome-tweaks
qt6Packages.qt6ct
kdePackages.qtstyleplugin-kvantum
xwayland 
xwayland-satellite
xdg-utils
wev
setxkbmap
libxcursor
libxcb
libxcb-cursor
swaynotificationcenter
#---For  Neovim Soft---
pyright
nodejs
python313Packages.lsprotocol
python313
uv
];
}
