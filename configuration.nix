 #Edit this configuration file to define what should be installed on
 
  
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, inputs, username, ... }:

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
       ./modules/home/firefox.nix
       ./modules/flatpak.nix
       ./modules/polkit-gnome.nix
       ./modules/L2TP.nix
       # ./modules/winbox.nix
       ./modules/swap.nix
       ./modules/printers.nix
        ./modules/xbox.nix
        ./modules/stylix.nix
        ./modules/dbi.nix
    ];

#--- Загрузчик ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true; 
  boot.kernelPackages = pkgs.linuxPackages_zen;

 ###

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
 # Для Графики AMD и работы звука через HDMI на intel
hardware.graphics = {
 enable = true;
enable32Bit = true;
extraPackages = with pkgs; [
    intel-media-driver # Для аппаратного ускорения видео и работы с дисплеями
    intel-vaapi-driver
  ];

};
#services.xserver.videoDrivers = [ "amdgpu" ]; # Необходимо отключить для адекватной работы драйверов в виртуалке

documentation.enable=false;

##Enable Flakes
nix.settings.experimental-features = ["nix-command" "flakes"];



home-manager.backupFileExtension = ".bak";

home-manager.users.${username} = {
stylix.targets.neovim.enable = false;
    imports = [
    ./modules/home/ghostty.nix
    ./modules/home/fastfetch.nix
    ./modules/home/tmux.nix
    ./modules/home/git.nix
    ./modules/zsh.nix
    ./modules/theme_icons.nix
     ./modules/nvim.nix
     ./modules/mimeApps.nix
     # ./modules/material.sync.nix

    ];


    home.stateVersion =  "26.05";

   
};

## Переменные окружения
environment.sessionVariables = {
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

programs.dconf.enable = true;
services.dbus.packages = [ pkgs.gcr ];


services.udev.extraRules = ''
  SUBSYSTEM=="usb", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="3000", MODE="0666"
'';



}
