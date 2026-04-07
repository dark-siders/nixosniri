 #Edit this configuration file to define what should be installed on
 
  
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  #--- Загрузчик ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_6_12;
  networking.hostName = "SRV"; # Define your hostname.

  #--- Сетевые настройки ---
#  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
# ПРОКСЯ

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Включение Network Manager и установка часового пояса
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Moscow";

# # --- Настройки Bluetooth --- 
#  hardware.bluetooth = {
#    enable = true;
#    powerOnBoot = true;
#    settings = {
#      General = {
#        Enable = "Source,Sink,Media,Socket";
#      };
#    };
#  };
#  services.blueman.enable = true;
#
# # Кастомные настройки WirePlumber для Bluetooth
#  environment.etc = {
#    "wireplumber/bluetooth.lua.d/51-bluez-config.lua".text = ''
#      bluez_monitor.rules = {
#        {
#          matches = {{ "bluez.device", "*" }},
#          apply_properties = {
#            ["bluez5.auto-connect"] = {"hfp_hs", "hsp_hs", "a2dp_sink"},
#            ["bluez5.codecs"] = {"sbc", "aac", "aptx", "ldac"},
#            ["bluez5.msbc-support"] = true,
#            ["bluez5.hw-volume"] = "auto"
#          }
#        }
#      }
#    '';
#  };
#
# 
#--- Локализация ---
  i18n.defaultLocale = "ru_RU.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };



    #Виртуализация
#programs.virt-manager.enable = true;
#hardware.graphics.enable = true; # Mesa
#services.spice-vdagentd.enable = true; # Драйвера для virt-manager 
#virtualisation.libvirtd.enable = true;
virtualisation.docker.enable =  true;
#
 # Для Графики AMD
# hardware.graphics.enable = true;
#services.xserver.videoDrivers = [ "amdgpu" ]; # Необходимо отключить для адекватной работы драйверов в виртуалке


   # --- Управление раскладкой клавиатуры 
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # -- Настройки пользователя
programs.zsh = {
    enable = true;
};

  users.users.darkside = {
    isNormalUser = true;
    description = "darkside";
    extraGroups = [ "networkmanager" "wheel" "storage" "disk" "plugdev" "libvirtd" ];
    packages = with pkgs; [];
    shell = pkgs.zsh;  #Включение ZSH По умолчанию
     openssh.authorizedKeys.keys = [
    "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC4pMhLB3CbjL5i4PU1w8gr7Lc0z2unKDumwJKMD26/oRLpskVqqV+M6KDzisYI8Z2YvJwgO+gXHso1tSZ9bOHKZU6ESnO35ptHSL4yQ6Uep8IE+Bh5Asi42Cn4mDqkKZDEmqMJFc39bYIYWsgLqFgCfl64uVINbITWSqnBrkUI43UgzQmVnt5gKx/f7tuXQKDs4qlLeP8xtvvtdd64mHT+Ik1pB5/UWhDAEAp8b68AJqN35ahjWI3iVD5l9Ep1+J9Ax+f3X0m2/spJFi0xhaeLIrYc9hnJHy5Zz7M/z8Z5F9XmPApvXUVxscEkxlC6V7Oi156X/w2tDSt9p+2qdG/cWNC6e89bcgpOaAV8tpr/8nIjkLORAYUG3oBl++qvHD00dSXN9yE7IMac6PzbanfQK96b9gkL2n7o7QmXbez9tSlDZax4qNEV2NeaGuoT+2zvy0/tJNQfJoXR83NKMjzk44/B16dwzHc2Kiv2GP9euigEk9z7PLm1fE2i3nc4hjM= darkside@archlinux"
  ];

  };

# АВТОЛОГИН
#
#services.displayManager.sddm = {
#  enable = true;
#  wayland.enable = true;
#};
#services.displayManager.defaultSession = "hyprland";
#
##Автологин без Юзер манагера
#services.displayManager.autoLogin = {
#  enable = true;
#  user = "darkside";
#};

 users.groups.video = {};
  #Група видео для пользователя чтоб яркостью на ноуте управлять


#--- СОФТ И ШРИФТЫ --- 

  # Включение несвободного софта
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [ # ТУТ прописывается  софт и шрифты

	##Шрифты##
    noto-fonts-cjk-sans
    font-awesome
    powerline-fonts
    powerline-symbols
    (nerdfonts.override { fonts = [ "NerdFontsSymbolsOnly" ]; })
    jetbrains-mono
    noto-fonts-extra
    noto-fonts-emoji
    jetbrains-mono
    nerdfonts

    ##---СОФТ Консольный

    wget 
    git
    curl 
    zsh
    stow
    fastfetch #Фетч
    ripgrep # Продвинутый Grep
    pyright #Linter Сервер для python
    python312 #Pyton
    python312Packages.python-lsp-server # Python LSP Сервер
    uv # Менеджер для Python
    neovim # Текстовый редактор
    kitty # Терминал
    htop # Системный монитор ресурсов
    alacritty # Терминал 
    tmux # Терминальный мультиплексор
    gnumake # утилита для сборки из исходников
    gcc # утилита для сборки из исходников
    ncdu # Консольный анализатор диска
    mosh # Продвинутый ssh
    tree # Дерево директорий
    pass # Менедер паролей
    yazi # Консольный проводник
    less # Просмотр текстовых файлов построчно
    gnupg # GPG Шифрование
    lsd # Продвинутый LS
    bat # Продвинутый cat
    micro # Текстовый редактор
    zip # Архиватор
    unzip # Архиватор
    wireguard-tools # WG-Tools
    yt-dlp # Загрузка с ютаба
    ffmpeg #  Кодировщик, обычно для yt-dlp

    wl-clipboard # Буфер обмена
    zoxide # продвинутый cd
    fzf # Утилита нечеткого поиска


    cifs-utils # Для подключения сетевых дисков
    gvfs # Системная корзина
    tldr # Продвинутый MAN
    udisks2 # Для управления и подключения дисков
    polkit_gnome # Менеджер доступа

  ];


 #### СЕРВИСЫ ДЛЯ РАБОТЫ СИСТЕМЫ И СОФТА ###
### Polkit Settings 
  security.polkit.enable = true; #Polikit для авторизации


 

########## --- Подключение Дисков ---

#NASS
 #fileSystems."/media/Synology" = {
#    device = "//192.168.88.73/darkside";
#    fsType = "cifs";
#    options = [ "credentials=/etc/nixos/smb-secrets"
#    "rw" 
#    "uid=1000"        # Укажите UID нужного пользователя
#    "gid=1000"        # Укажите GID нужной группы
#    "file_mode=0770"   # Установите права на файлы
#    "dir_mode=0770"    # Установите права на директории

#    ];
#  };
#
#fileSystems."/media/DataLinux" = {
#    device = "/dev/disk/by-uuid/e46433d4-1939-45a1-8e6b-a69a8fcd93e4";
#    fsType = "ext4";
#    options = [ "rw" "noatime" ];
#  };
#
#fileSystems."/media/1TB" = {
#    device = "/dev/disk/by-uuid/0bc326d7-2e9e-4421-922a-27886947b99d";
#    fsType = "ext4";
#    options = [ "rw" "noatime" ];
#  };
#
#
# environment.etc."tmpfiles.d/home-disks.conf".text = ''
#    d /media/DataLinux 0770 darkside users -
#    d /media/1TB 0770 darkside users -
#
#    d /media/Synology 0770 darkside users -
#    '';
###########


  # programs.mtr.enable = true;
   programs.gnupg.agent = { 
	enable = true; # Включение поддержки паролей gpg
  #   enableSSHSupport = true;
   };



# Всякая системная шваль

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
 services.openssh = {
     enable = true;
     settings.PasswordAuthentication = false;  # отключаем вход по паролю для безопасности
     settings.KbdInteractiveAuthentication = false;
  # При необходимости разрешите root-вход (не рекомендуется)
     settings.PermitRootLogin = "no";

 };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
 
}


