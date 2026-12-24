{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/disks.nix # Исправь модуль дисков на свои данные, и раскоментируй эту строку если нужно подключить диски (Не забудь включить diskEnable= True в meta.nix)
  ];
  my.autoLogin.enable = false; # Автологин в систему отключен, Если необходимо включить, смените на true
}
