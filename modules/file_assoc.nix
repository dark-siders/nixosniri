{ pkgs, ... }:

{
  # Убедитесь, что программы установлены
  home.packages = with pkgs; [
    imv
    vlc
  ];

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
      "text/plain"               = [ "nvim.desktop" ];
      "text/markdown"            = [ "nvim.desktop" ];
      "text/x-shellscript"       = [ "nvim.desktop" ]; # .sh / bash scripts
      "text/x-python"            = [ "nvim.desktop" ];
      "text/x-c"                 = [ "nvim.desktop" ];
      "text/x-c++"               = [ "nvim.desktop" ];
      "text/css"                 = [ "nvim.desktop" ];
      "text/html"                = [ "nvim.desktop" ];
      "application/json"         = [ "nvim.desktop" ];
      "application/x-yaml"       = [ "nvim.desktop" ];
      "application/toml"         = [ "nvim.desktop" ];
      "application/xml"          = [ "nvim.desktop" ];
      "application/x-nix"        = [ "nvim.desktop" ]; # .nix файлы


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
