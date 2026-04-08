{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    # Включаем подсказки и подсветку
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    # Плагины Zsh: подключаем тему Powerlevel10k
    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];

    # Алиасы
    shellAliases = {
      cls = "clear";
      ls  = "lsd";
      yt  = "cd /home/darkside/youtube && yt-dlp -f 'bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best'";
    };

    # Oh My Zsh
    ohMyZsh = {
      enable = true;
      theme  = "powerlevel10k/powerlevel10k";
      plugins = [ "git" "docker" "z" "fzf" "history" ];
    };

    # Source для дополнительного содержимого, например ~/.p10k.zsh
    initExtra = ''
      if [[ -f ~/.p10k.zsh ]]; then
        source ~/.p10k.zsh
      fi
    '';
  };

  # Опционально: сделать Powerlevel10k доступным в системных пакетах
  environment.systemPackages = [
    pkgs.zsh-powerlevel10k
    pkgs.lsd
    pkgs.yt-dlp
  ];
}
