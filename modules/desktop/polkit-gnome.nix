{ ... }:

{
  # Включение polkit. Агент аутентификации предоставляет сам noctalia (встроен в shell),
  # поэтому отдельный polkit-gnome-агент больше не нужен.
  security.polkit.enable = true;
}
