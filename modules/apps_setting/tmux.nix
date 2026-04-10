{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    shortcut = "b"; # По умолчанию Ctrl+b
    baseIndex = 1;
    mouse = true;
    # Автоматически переименовывает окна при удалении одного из них
    extraConfig = ''
      set-option -sa terminal-overrides ",xterm*:Tc"
      set -g pane-base-index 1
      set-window-option -g pane-base-index 1
      set-option -g renumber-windows on

      # Ручное подключение темы, если плагин из nixpkgs ведет себя иначе
      # Но ниже мы подключим его как плагин
    '';

    plugins = with pkgs.tmuxPlugins; [
      sensible
      {
        # Используем catppuccin из стандартных пакетов nixpkgs
        plugin = catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavor 'frappe'
          set -g @catppuccin_window_tabs_enabled on # Пример опции для версии от dreamsofcode
        '';
      }
    ];
  };
}