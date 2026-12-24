{ ... }:
{

  home-manager.users.darkside.my.zsh.extraAliases = {
    yt = "cd ~/youtube && yt-dlp -f 'bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best'";
    obsidian_pull = "cd /media/DataLinux/Obsidian && git pull";
    obsidian_push = "cd ~ && ./ObsidianBase.sh";
    dbi = "dbibackend";
  };
}
