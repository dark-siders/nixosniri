{config, pkgs, inputs, ...}:
{

environment.systemPackages = with pkgs; [
niri 
noctalia-shell
rofi
firefox
nautilus
gnome-disk-utility
grim 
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
xwayland 
xwayland-satellite 
 ];
}
