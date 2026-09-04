{ pkgs, ... }:

{
  # Убедитесь, что программы установлены
  home.packages = with pkgs; [
    imv
    vlc
  ];

  xdg.desktopEntries.nvim-terminal = {
    name = "Neovim (Terminal)";
    exec = "ghostty -e nvim %F";
    terminal = false;
    mimeType = [
      "text/plain"
      "text/markdown"
      "text/x-shellscript"
      "application/x-shellscript"
      "text/x-python"
      "text/x-c"
      "text/x-c++"
      "text/css"
      "text/html"
      "application/json"
      "application/x-yaml"
      "application/toml"
      "application/xml"
      "application/x-nix"
    ];
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
        # Браузер -> Firefox
# "text/html"                = [ "firefox.desktop" ];
"application/xhtml+xml"    = [ "firefox.desktop" ];
"x-scheme-handler/http"    = [ "firefox.desktop" ];
"x-scheme-handler/https"   = [ "firefox.desktop" ];
"x-scheme-handler/about"   = [ "firefox.desktop" ];
"x-scheme-handler/unknown" = [ "firefox.desktop" ];
      # Изображения -> imv
      "image/jpeg" = [ "imv.desktop" ];
      "image/png"  = [ "imv.desktop" ];
      "image/gif"  = [ "imv.desktop" ];
      "image/webp" = [ "imv.desktop" ];

      # Видео -> VLC
      "video/mp4"         = [ "mpv.desktop" ];
      "video/x-matroska"  = [ "mpv.desktop" ]; # .mkv
      "video/quicktime"   = [ "mpv.desktop" ]; # .mov
      "video/webm"        = [ "mpv.desktop" ];
  # Текстовые файлы и исходный код -> Neovim
      "text/plain"               = [ "nvim-terminal.desktop" ];
      "text/markdown"            = [ "nvim-terminal.desktop" ];
      "text/x-shellscript"       = [ "nvim-terminal.desktop" ]; # .sh / bash scripts
      "application/x-shellscript" = [ "nvim-terminal.desktop" ];
      "text/x-python"            = [ "nvim-terminal.desktop" ];
      "text/x-c"                 = [ "nvim-terminal.desktop" ];
      "text/x-c++"               = [ "nvim-terminal.desktop" ];
      "text/css"                 = [ "nvim-terminal.desktop" ];
      "text/html"                = [ "nvim-terminal.desktop" ];
      "application/json"         = [ "nvim-terminal.desktop" ];
      "application/x-yaml"       = [ "nvim-terminal.desktop" ];
      "application/toml"         = [ "nvim-terminal.desktop" ];
      "application/xml"          = [ "nvim-terminal.desktop" ];
      "application/x-nix"        = [ "nvim-terminal.desktop" ]; # .nix файлы


    # Аудио -> Amberol
      "audio/mpeg" = [ "io.bassi.Amberol.desktop" ]; # .mp3
      "audio/flac" = [ "io.bassi.Amberol.desktop" ];
      "audio/ogg"  = [ "io.bassi.Amberol.desktop" ];
      "audio/wav"  = [ "io.bassi.Amberol.desktop" ];
      "audio/aac"  = [ "io.bassi.Amberol.desktop" ];

      # Архивы -> Nautilus (открытие/просмотр папкой или через встроенный обработчик)
      "application/zip"                  = [ "org.gnome.Nautilus.desktop" ];
      "application/x-tar"                = [ "org.gnome.Nautilus.desktop" ];
      "application/x-compressed-tar"     = [ "org.gnome.Nautilus.desktop" ]; # .tar.gz
      "application/x-bzip-compressed-tar"= [ "org.gnome.Nautilus.desktop" ]; # .tar.bz2
      "application/x-7z-compressed"      = [ "org.gnome.Nautilus.desktop" ]; # .7z
      "application/x-rar"                = [ "org.gnome.Nautilus.desktop" ]; # .rar    
      };
  };
}
