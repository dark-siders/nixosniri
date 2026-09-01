{
  hostName = "nixos"; # Сменить на желаемый
  userName = "username";
  gpuType = "intel";          # intel | amd | nvidia | vm
  role = "desktop";           # desktop | server | vm
  timeZone = "Europe/Moscow"; # Часовой пояс
  defaultLocale = "ru_RU.UTF-8"; # Дефолтная локаль
  diskEnable = false;          # false — если чужой hardware / своя разметка
  system = "x86_64-linux";
}
