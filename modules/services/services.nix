{config, pkgs, ...}:

{

    
 #### СЕРВИСЫ ДЛЯ РАБОТЫ СИСТЕМЫ И СОФТА ###
### Polkit Settings 
  security.pam.services.swaylock = {};

 security.polkit.extraConfig = ''
  polkit.addRule(function(action, subject) {
    if (action.id.indexOf("org.freedesktop.udisks2.") == 0) {
      return polkit.Result.YES;
    }
  });
''; 




 #Всякие системные настройки для адекватной работы софта
services.udisks2.enable = true;  # Настройка отображения дисков в GnomeDisks
services.devmon.enable = true;
services.gvfs.enable = true;
# Включение необходимых сервисов
  services = {
    dbus.enable = true;
    upower.enable = true;
  };

# programs.brightnessctl.enable = true; # Активация сервиса регулировки яркости

networking.networkmanager.enable = true;
programs.niri.enable =  true;
services.power-profiles-daemon.enable =  true;
programs.kdeconnect.enable = true;
## СЕрвисы для работы xwayland
services.xserver.enable = true;
services.xserver.displayManager.startx.enable = false;
services.xserver.desktopManager.xterm.enable = false;

programs.xwayland.enable = true;
programs.nix-ld.enable = true;
programs.nix-ld.libraries = with pkgs; [
libGL
libGLU
];


programs.dconf.enable = true;
services.dbus.packages = [ pkgs.gcr ];


services.udev.extraRules = ''
  SUBSYSTEM=="usb", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="3000", MODE="0666"
'';

}



