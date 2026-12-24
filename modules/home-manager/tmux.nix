{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    shortcut = "b"; # По умолчанию Ctrl+b
    baseIndex = 1;
    mouse = true;
    newSession = true;
    escapeTime = 0;
    # Автоматически переименовывает окна при удалении одного из них
    extraConfig = ''
      
            set-option -sa terminal-overrides ",xterm*:Tc"
            set -g pane-base-index 1
            set-window-option -g pane-base-index 1
            set-option -g renumber-windows on
      
            # Ручное подключение темы, если плагин из nixpkgs ведет себя иначе
            # Но ниже мы подключим его как плагин
            # --- Горячие клавиши (Keybindings) ---
            # Использование Alt без префикса (M = Alt, -n = без вызова Ctrl+b):
      
            # Переключение на предыдущую/следующую сессию (Alt + [ и Alt + ])
            bind-key -n M-[ switch-client -p
            bind-key -n M-] switch-client -n
      
            # Быстрое переключение на самую последнюю активную сессию (Alt + S)
            bind-key -n M-s switch-client -l
      
            # Меню выбора сессий со списком и превью (Ctrl+b + s — стандартное,
            # но можно переназначить, например, на Ctrl+b + Space или Alt+w)
            bind-key -n M-w choose-tree -s
      
            # --- Навигация по вкладкам (Windows) ---
            # Создать новую вкладку (Alt + c)
            bind-key -n M-c new-window -c "#{pane_current_path}"
      
            # Быстрое переключение вкладок (Alt + h и Alt + l как в Vim)
            bind-key -n M-h previous-window
            bind-key -n M-l next-window
      
            # Быстрый переход по цифрам (Alt + 1..9)
            bind-key -n M-1 select-window -t 1
            bind-key -n M-2 select-window -t 2
            bind-key -n M-3 select-window -t 3
            bind-key -n M-4 select-window -t 4
            bind-key -n M-5 select-window -t 5
      
    '';

    plugins = with pkgs.tmuxPlugins; [
      sensible
      gruvbox
      {
        plugin = resurrect;
        extraConfig = ''
          
                    set -g @resurrect-strategy-nvim 'session'
                    set -g @resurrect-capture-pane-contents 'on'
        '';
      }
      {
        plugin = continuum;
        extraConfig = ''
          
                    set -g @continuum-restore 'on'
                    set -g @continuum-save-interval '15'
        '';
      }
    ];
  };
}
