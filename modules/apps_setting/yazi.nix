{ pkgs, ... }:

{
  # Настройка Yazi - консольного файлового менеджера
  home.file = {
    ".config/yazi/yazi.toml".text = ''
      # Main configuration
      [manager]
      show_hidden = true
      sort_by = "natural"
      sort_sensitive = false
      sort_reverse = false
      linemode = "size"

      [preview]
      tab_size = 2
      max_width = 600

      [opener]
      edit = [
        { run = '${pkgs.neovim}/bin/nvim "$@"', block = true, desc = "Edit" },
      ]
      open = [
        { run = 'xdg-open "$@"', block = false, desc = "Open" },
      ]

      [open]
      text = "edit"
      pdf = "open"
      image = "open"
    '';

    ".config/yazi/theme.toml".text = ''
      # Gruvbox Theme for Yazi
      [colors]
      # Background/Foreground
      bg = "#282828"
      fg = "#ebdbb2"
      
      # Accents
      primary = "#d79921"
      secondary = "#a89984"
      
      # Status/UI
      status = "#3c3836"
      border = "#504945"
      
      # Folders/Files
      folder = "#d79921"
      file = "#ebdbb2"
      
      # Special
      symlink = "#458588"
      hidden = "#665c54"
      
      # Selection
      selection = "#504945"
      selection_fg = "#ebdbb2"
    '';
  };

  # Установка редактора по умолчанию
  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
