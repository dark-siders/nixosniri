{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    # Включаем подсказки и подсветку
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

       

    # Алиасы
    shellAliases = {
    record = "wf-recorder --audio --file=recording_with_audio.mp4";
    cls = "clear";
    ls  = "lsd";
    yt  = "cd /home/darkside/youtube && yt-dlp -f 'bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best'";
    };
    promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";


    # Oh My Zsh
    ohMyZsh = {
      enable = true;
      # theme  = "powerlevel10k/powerlevel10k";
      plugins = [ "git" "docker" "z" "fzf" "history" ];
    };

      };

  # Опционально: сделать Powerlevel10k доступным в системных пакетах
  environment.systemPackages = [
    pkgs.zsh-powerlevel10k
    pkgs.lsd
    pkgs.yt-dlp
  ];
}
