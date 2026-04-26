 #Edit this configuration file to define what should be installed on
 
  
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
        ./modules/bluetooth.nix
      ./modules/locale.nix
      ./modules/sound.nix
      ./modules/userset.nix
      ./modules/keyboard.nix
     ./modules/virtualization.nix
      ./modules/services.nix
      ./modules/xdg-portal.nix
      ./modules/systemset.nix
      ./modules/programs_general.nix
       ./modules/mirrors.nix
       ./modules/fonts.nix
       ./modules/autoclean.nix
       ./modules/apps_setting/firefox.nix
       ./modules/flatpak.nix
       ./modules/polkit-gnome.nix
       ./modules/noctalia.nix
       ./modules/L2TP.nix
       # ./modules/stylix.nix
       ./modules/winbox.nix
       ./modules/swap.nix
       ./modules/printers.nix
    ];





###Отключаем проблемы со Stylix

disabledModules = [
    "${inputs.stylix}/modules/gnome/nixos.nix"
  ];
#--- Загрузчик ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true; 
  boot.kernelPackages = pkgs.linuxPackages_zen;
  # boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;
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
hardware.graphics = {
 enable = true;
enable32Bit = true;
};
#services.xserver.videoDrivers = [ "amdgpu" ]; # Необходимо отключить для адекватной работы драйверов в виртуалке

documentation.enable=false;

##Enable Flakes
nix.settings.experimental-features = ["nix-command" "flakes"];



home-manager.users.darkside = {

    disabledModules = [
     "modules/anki/hm.nix"
  ];


    imports = [
    ./modules/apps_setting/ghostty.nix
    ./modules/apps_setting/fastfetch.nix
    ./modules/apps_setting/tmux.nix
   ./modules/apps_setting/git.nix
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
     DISPLAY = ":0";
  # Для Wayland
  XDG_SESSION_TYPE = "wayland";
  XDG_CURRENT_DESKTOP = "niri";
  XDG_SESSION_DESKTOP = "niri";
};




 programs.niri = {
    enable = true;
    # xwayland.enable = true;  
    package = pkgs.niri;
 };

    ### --- Настройка Темы Оформления ---

# черная по всей системе
services.xserver.displayManager.sessionCommands = ''
  ${pkgs.dconf}/bin/dconf write /org/gnome/desktop/interface/color-scheme "prefer-dark"
'';
programs.dconf.enable = true;
services.dbus.packages = [ pkgs.gcr ];
environment.variables = {
  GTK_THEME = "Gruvbox-Dark-B";
};

environment.systemPackages = with pkgs; [
  gruvbox-gtk-theme
  gruvbox-plus-icons
];

}

