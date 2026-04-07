{config, pkgs, ...}:
{

  # Включение несвободного софта
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [ # ТУТ прописывается  софт и шрифты

	##Шрифты##
	#fonts = with pkgs;[
  	#noto-fonts-cjk-sans
  #	font-awesome
#	powerline-fonts
#	nerdfonts
 #  	powerline-symbols
#(nerdfonts.override { fonts = [ "FiraCode" "Hack" ]; })
#	 jetbrains-mono
   #	noto-fonts
    	#noto-fonts-color-emoji
    	#jetbrains-mono
    	#nerd-fonts.symbols-only
	#];

    ##---СОФТ Консольный

    wget 
    git
    curl 
    zsh
    fastfetch #Фетч
    ripgrep # Продвинутый Grep
    pyright #Linter Сервер для python
    python312 #Pyton
    python312Packages.python-lsp-server # Python LSP Сервер
    uv # Менеджер для Python
    neovim # Текстовый редактор
    kitty # Терминал
    ghostty # Терминал
    htop # Системный монитор ресурсов
    alacritty # Терминал 
    tmux # Терминальный мультиплексор
    gnumake # утилита для сборки из исходников
    gcc # утилита для сборки из исходников
    ncdu # Консольный анализатор диска
    mosh # Продвинутый ssh
    tree # Дерево директорий
    pass # Менедер паролей
    light # Яркость на ноутбуке
    brightnessctl # Яркость на ноутбуке
    yazi # Консольный проводник
    less # Просмотр текстовых файлов построчно
    gnupg # GPG Шифрование
    lsd # Продвинутый LS
    bat # Продвинутый cat
    micro # Текстовый редактор
    zip # Архиватор
    unzip # Архиватор
    jq # Обработка JSON
    libnotify # Менеджер уведомлений
    wireguard-tools # WG-Tools
    yt-dlp # Загрузка с ютаба
    ffmpeg #  Кодировщик, обычно для yt-dlp
    stow # Симлинкер для управления дотами

    ### --- Софт Графический ---

    #hyprland # Оконный менеджер
    niri
    waybar # Бар для hyprland
    # wofi  # Лаунчер запуска приложений
    rofi
    firefox # Браузер
    anilibria-winmaclinux # Клиент Аниме анилибрии
    remmina # RDP Клиент
    blueman # Для блютуза
    gnome-tweaks # Доп настройки Gnome для установки тем
    gnome-disk-utility # Утилита для работы с дисками
    telegram-desktop # Клиент телеги
    hypridle # Менеджер электропитания
    # hyprlock # Экран блокировки
    nautilus # Файловый менеджер
    swaynotificationcenter # Демон уведомлений
    networkmanagerapplet # Управление сетью
    grim # Для скриншотов
    slurp # Для скриншотов
    scrot # Для скриншотов
    wl-clipboard # Буфер обмена
    zoxide # продвинутый cd
    fzf # Утилита нечеткого поиска
    cmus # Музыкальный проигрыватель
    imv # Просмотрщик видео и изображений 
    mpv # Просмотщик видео и изображений
    obsidian # Продвинутый заметочник
    vlc # Медиа плеер
    anydesk # клиент andesk
    spotify # клиент спотифай
    syncthing # Синхронизатор файлов
    qbittorrent # Торрент клиент


    #--- Доп софт для стационарного пк ---

    winbox #  Gui Клиент для роутеров
    winbox4 # Gui Клиент для роутров
    virt-manager # Менеджер виртуальных машин
    libvirt # Компонент для гипервизора
    qemu_full # Гипервизор
    OVMFFull # Поддержка UEFI для qemu
    lutris # Игровой лаунчер
    heroic # Игровой лаунчер
    kdePackages.kdenlive # Видеомонтажка
    corectrl # Для управления видеокартами AMD
    steam # Клиент стима
    linuxKernel.packages.linux_zen.xone # Подключение рессивера геймпада XBOX


########## Софт для адекватной работы графики
    #dxvk 
   # vulkan-loader 
   # libGL 
   # libva 
   # libvdpau 
    #libpulseaudio 
    #mesa-demos 
    #virtualgl 
   # virtualglLib 
    #mesa 
   # mesa.drivers 
  #  vulkan-loader 
 #   vulkan-validation-layers 
#    amdvlk 
##########


    obs-studio # OBS
    qdiskinfo # Мониторинг состояния дисков
    parted # Работа с разделами дисков


    #--- Софт для системных приложений ---
    xdg-desktop-portal
    xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland
    xorg.setxkbmap
    xdg-utils
    nwg-look # Для установки тем и иконок
    power-profiles-daemon # Меню управление питанием
    cifs-utils # Для подключения сетевых дисков
    gvfs # Системная корзина
    cinnamon-translations # Локализация NEMO
    wireplumber # Для управления звуком
    pipewire # Для управления звуком
    swww # Установщик обоев
    pavucontrol # Для управления звуком
    tldr # Продвинутый MAN
    wev # Для определения нажатых клавиш
    networkmanager-l2tp # Сетевой клиент L2
    xl2tpd # Компанент для сетевого клиента L2
    libreswan # Компанент для сетевого клиента L2
    networkmanager-sstp # Сетевой клиент SSTP
    sstp # Сетевой клиент SSTP
    udisks2 # Для управления и подключения дисков
    polkit_gnome # Менеджер доступа
    gsettings-desktop-schemas # настройки цветовой схемы
    gnome-themes-extra # настройки цветовой схемы
    gtk4 # Поддержка GTK-4 тем
    catppuccin-gtk # GTK тема капучин
    dconf-editor # Редактор настроек GTK

  ];
}
