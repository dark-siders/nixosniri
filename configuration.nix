 #Edit this configuration file to define what should be installed on
 
  
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
        # <home-manager/nixos>
      # ./hardware-configuration.nix
     ./modules/bluetooth.nix
      ./modules/locale.nix
      # ./modules/disks_pc.nix
      ./modules/sound.nix
      ./modules/userset.nix
      ./modules/keyboard.nix
     ./modules/virtualization.nix
   #   ./modules/steam.nix
      ./modules/services.nix
      ./modules/xdg-portal.nix
      ./modules/systemset.nix
      ./modules/programs_general.nix
 #     ./modules/amd_graphics.nix
       ./modules/mirrors.nix
       ./modules/fonts.nix
       ./modules/autoclean.nix
       ./modules/apps_setting/firefox.nix
       ./modules/flatpak.nix
       # ./modules/apps_setting/obs.nix
       ./modules/polkit-gnome.nix
       ./modules/noctalia.nix
       # ./modules/wayland.nix
    ];


#--- Загрузчик ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;
  networking.hostName = "nixos"; # Define your hostname.

  #--- Сетевые настройки ---
#  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
# ПРОКСЯ

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Включение Network Manager и установка часового пояса
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Moscow";
 # Для Графики AMD
# hardware.graphics.enable = true;
#services.xserver.videoDrivers = [ "amdgpu" ]; # Необходимо отключить для адекватной работы драйверов в виртуалке

documentation.enable=false;

##Enable Flakes
nix.settings.experimental-features = ["nix-command" "flakes"];



home-manager.users.darkside = {
    imports = [
    ./modules/apps_setting/ghostty.nix
    ./modules/apps_setting/fastfetch.nix
    ./modules/apps_setting/tmux.nix
   # ./modules/apps_setting/git.nix
   ./modules/zsh.nix
   ./modules/theme_icons.nix
    ];

    home.stateVersion =  "25.05";
};

#--- СОФТ И ШРИФТЫ --- 




  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.

## Переменные окружения
environment.sessionVariables = {
  # Для Wayland
  XDG_SESSION_TYPE = "wayland";
  XDG_CURRENT_DESKTOP = "niri";
  XDG_SESSION_DESKTOP = "niri";
};


 #Nemo Как основной Ф.М
# Устанавливаем Nemo как дефолтный файловый менеджер
# environment.variables = {
#   XDG_OPEN = "nemo";
# };


    programs.niri = {
    	enable = true;
    	#xwayland.enable = true;
 };

    ### --- Настройка Темы Оформления ---

# черная по всей системе
services.xserver.displayManager.sessionCommands = ''
  ${pkgs.dconf}/bin/dconf write /org/gnome/desktop/interface/color-scheme "prefer-dark"
'';

 
}

