{ pkgs, ... }:

{
  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Gruvbox Dark";
      term = "xterm-256color";
      background-opacity = 0.8;
      gtk-titlebar = true;
      font-size = 12;
      font-family = "JetBrains Mono";
      window-decoration = false;

      keybind = [
        # Убираем дефолтные конфликтующие сплиты
        "ctrl+shift+e=unbind"
        "ctrl+shift+o=unbind"

        # Создание сплитов (без лишних префиксов)
        "ctrl+shift+h=new_split:left"
        "ctrl+shift+j=new_split:down"
        "ctrl+shift+k=new_split:up"
        "ctrl+shift+l=new_split:right"

        # Переход между сплитами
        "ctrl+alt+h=goto_split:left"
        "ctrl+alt+j=goto_split:down"
        "ctrl+alt+k=goto_split:up"
        "ctrl+alt+l=goto_split:right"
      ];
    };
  };
}
