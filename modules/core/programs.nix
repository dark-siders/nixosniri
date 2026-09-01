{config, pkgs, inputs, ...}:

{

environment.systemPackages = with pkgs; [
  # Сеть / базовые
  wget 
  git
  curl
  mosh 
  nh

  # Shell / CLI
  zsh 
  starship 
  fastfetch 
  ripgrep 
  lsd 
  bat 
  tree 
  less 
  tldr
  zoxide 
  fzf
  jq

  # Редакторы / разработка
  neovim
  micro
  pyright
  python313
  python313Packages.lsprotocol 
  uv
  nodejs
  gnumake
  gcc

  # Системные утилиты
  htop
  ncdu
  brightnessctl
  pass
  gnupg
  zip
  unzip
  libnotify
  libmtp 
  mtpfs

  # Медиа CLI
  yt-dlp 
  ffmpeg
  cmus
];

}
