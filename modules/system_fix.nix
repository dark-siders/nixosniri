{ config, pkgs, ... }:

{
  # Этот модуль работает на уровне системы (root) и очищает конфликтующие 
  # папки пользователя ПЕРЕД тем, как Home Manager начнет свою работу.
  system.activationScripts.cleanupHomeManagerConfigs = {
    text = ''
      USER_HOME="/home/darkside"
      
      # Очистка Ghostty
      if [ -d "$USER_HOME/.config/ghostty" ] && [ ! -L "$USER_HOME/.config/ghostty" ]; then
        echo "System Activation: Backing up $USER_HOME/.config/ghostty"
        mv "$USER_HOME/.config/ghostty" "$USER_HOME/.config/ghostty.bak"
      fi

      # Очистка GTK-4.0
      if [ -d "$USER_HOME/.config/gtk-4.0" ] && [ ! -L "$USER_HOME/.config/gtk-4.0" ]; then
        echo "System Activation: Backing up $USER_HOME/.config/gtk-4.0"
        mv "$USER_HOME/.config/gtk-4.0" "$USER_HOME/.config/gtk-4.0.bak"
      fi
    '';
  };
}
