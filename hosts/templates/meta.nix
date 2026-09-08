{
  hostName = "nixos"; # Сменить на желаемый
  userName = "username"; # Имя пользователя (Home-Manager)
  gpuType = "intel";          # intel | amd | nvidia | vm
  # role = "desktop";           # desktop | server | vm  # ничего из этого пока не используется
  timeZone = "Europe/Moscow"; # Часовой пояс
  defaultLocale = "ru_RU.UTF-8"; # Дефолтная локаль
  diskEnable = false;          # false — если чужой hardware / своя разметка
  system = "x86_64-linux"; # Архитектура системы
  gitName = "user";        # Git: имя пользователя (заглушка)
  gitEmail = "user@test.com"; # Git: email (заглушка)
  portprotonEnable = false; # PortProtonQt — по умолчанию выключен
}
