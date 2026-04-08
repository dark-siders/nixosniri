{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    # Включаем подсказки и подсветку
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

       

    # Алиасы
    shellAliases = {
      cls = "clear";
      ls  = "lsd";
      yt  = "cd /home/darkside/youtube && yt-dlp -f 'bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best'";
    };
    promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";

#  let
#     p10k = builtins.readFile $HOME/nixosniri/zshSetngs/.p10k;
# in {
#         program.zsh.initExtra = p10k;
#     }

    # Oh My Zsh
    ohMyZsh = {
      enable = true;
      theme  = "powerlevel10k/powerlevel10k";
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
