{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    # Включаем подсказки и подсветку
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

       

    # Алиасы
    shellAliases = {
    nrt = "sudo nixos-rebuild test " ;
    nrs = "sudo nixos-rebuild switch ";
    record = "wf-recorder --audio --file=recording_with_audio.mp4";
    cls = "clear";
    ls  = "lsd";
    yt  = "cd /home/darkside/youtube && yt-dlp -f 'bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best'";
    yt_music = "yt-dlp -x --audio-format flac";
    gs = "git status";
    obsidian_pull =  "cd /media/DataLinux/Obsidian && git pull";
    obsidian_push =  "cd ~ && ./ObsidianBase.sh";
    gemini =  "npx @google/gemini-cli";
    dbibackend = "dbi";
    };
    

    



    initContent = ''
    # source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    # # source ~/powerlevel10k/powerlevel10k.zsh-theme
    # [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
    eval "$(starship init zsh)"
    export STARSHIP_CONFIG=~/.config/starship/gruvbox.toml
'';

    # Oh My Zsh
    oh-my-zsh = {
      enable = true;
      # theme  = "powerlevel10k/powerlevel10k";
      plugins = [ "git" "docker" "z" "fzf" "history" ];
    };

      };


     # source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";


  # Опционально: сделать Powerlevel10k доступным в системных пакетах
  home.packages = [
    pkgs.zsh-powerlevel10k
    pkgs.lsd
    pkgs.yt-dlp
  ];
}
