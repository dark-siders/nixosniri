{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    #./modules/disks.nix Исправь модуль дисков на свои данные, и раскоментируй эту строку если нужно подключить диски 
  ];
}
