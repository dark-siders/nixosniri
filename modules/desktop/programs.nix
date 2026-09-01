{config, pkgs, inputs, ...}:
{


environment.systemPackages = with pkgs; [
 
niri 
noctalia-shell 
rofi
firefox
chromium
telegram-desktop
nautilus 
gnome-disk-utility
obsidian 
qbittorrent 
anydesk
remmina
kdePackages.kdeconnect-kde
amberol
vlc
mpv
imv
obs-studio 
wf-recorder

#---Скриншоты, буфер обмена, отображение 
grim 
slurp 
scrot 
wl-clipboard 
cliphist
wdisplays
#---Темы, GTK, XDG

nwg-look 
adw-gtk3
gnome-tweaks
gnome-themes-extra
gsettings-desktop-schemas 
gtk4 dconf-editor
xdg-utils
# xdg-desktop-portal* уже должны быть в xdg-portal.nix

#---XWayland и совместимость
xwayland 
xwayland-satellite
libxcursor 
libxcb 
libxcb-cursor
#--Питание/IDLE
swayidle 
caffeine-ng 
power-profiles-daemon
 ];
}
