{ config, lib, ... }:

{
  # Этот модуль автоматически очищает конфликтующие директории перед тем, 
  # как Home Manager создаст симлинки. Это решает проблему ошибок при сборке,
  # когда приложения создают реальные папки там, где HM ожидает создать симлинк.
  home.activation = {
    cleanupConflictingConfigs = {
      arch = "all";
      before = [ "writeBoundary" ]; # Выполняется ДО создания симлинков в домашней директории
      do = ''
        # Резервное копирование Ghostty
        if [ -d "$HOME/.config/ghostty" ] && [ ! -L "$HOME/.config/ghostty" ]; then
          echo "Home Manager: Backing up existing ghostty config to ghostty.bak..."
          mv "$HOME/.config/ghostty" "$HOME/.config/ghostty.bak"
        fi

        # Резервное копирование GTK-4.0
        if [ -d "$HOME/.config/gtk-4.0" ] && [ ! -L "$HOME/.config/gtk-4.0" ]; then
          echo "Home Manager: Backing up existing gtk-4.0 config to gtk-4.0.bak..."
          mv "$HOME/.config/gtk-4.0" "$HOME/.config/gtk-4.0.bak"
        fi
      '';
    };
  };
}
