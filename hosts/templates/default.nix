{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    #./modules/disks.nix Исправь модуль дисков на свои данные, и раскоментируй эту строку если нужно подключить диски 
  ];
  my.autoLogin.enable = false; # Автологин в систему отключен, Если необходимо включить, смените на true
}
