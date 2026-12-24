{
  config,
  pkgs,
  lib,
  ...
}:

{

  options.my.disk.enable = lib.mkEnableOption "Use custom disk layout from this repo";
  config = lib.mkIf config.my.disk.enable {
    ########## --- Подключение Дисков ---

    #Сетевая Шара
    fileSystems."/media/Share" = {
      # Путь в системе куда монтируем сетевую шару
      device = "//share/user"; # Путь к сетевой шаре
      fsType = "cifs";
      options = [
        "credentials=/etc/nixos/smb-sec" # В этот файл авторизационные данные
        "rw"
        "uid=1000" # Укажите UID нужного пользователя
        "gid=1000" # Укажите GID нужной группы
        "file_mode=0770" # Установите права на файлы
        "dir_mode=0770" # Установите права на директории
      ];
    };
    # Физические диски
    fileSystems."/media/Disk1" = {
      # Куда монитируем
      device = "/dev/disk/by-uuid/..."; # Укажи UUID Подключаемого диска
      fsType = "ext4"; # Укажи файловую систему твоего диска..
      options = [
        "rw"
        "noatime"
      ];
    };

    # Второй диск при необходимости
    fileSystems."/media/Disk2" = {
      # Куда монитируем
      device = "/dev/disk/by-uuid/..."; # Укажи UUID Подключаемого диска
      fsType = "ext4"; # Укажи файловую систему твоего диска..
      options = [
        "rw"
        "noatime"
      ];
    };

    environment.etc."tmpfiles.d/home-disks.conf".text = ''
      d /media/Share 0770 YOUR_USER users - # Укажи вместо `YOUR_USER` имя своего пользователя
      d /media/Disk1 0770 YOUR_USER users - # Укажи вместо `YOUR_USER` имя своего пользователя
      d /media/Disk2 0770 YOUR_USER users - # Укажи вместо `YOUR_USER` имя своего пользователя

    '';

  };

}
