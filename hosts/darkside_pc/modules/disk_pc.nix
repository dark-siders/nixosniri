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

    #NASS
    fileSystems."/media/Synology" = {
      device = "//192.168.88.73/darkside";
      fsType = "cifs";
      options = [
        "credentials=/etc/nixos/smb-sec"
        "rw"
        "uid=1000" # Укажите UID нужного пользователя
        "gid=1000" # Укажите GID нужной группы
        "file_mode=0770" # Установите права на файлы
        "dir_mode=0770" # Установите права на директории
      ];
    };

    fileSystems."/media/DataLinux" = {
      device = "/dev/disk/by-uuid/e46433d4-1939-45a1-8e6b-a69a8fcd93e4";
      fsType = "ext4";
      options = [
        "rw"
        "noatime"
      ];
    };

    fileSystems."/media/1TB" = {
      device = "/dev/disk/by-uuid/0bc326d7-2e9e-4421-922a-27886947b99d";
      fsType = "ext4";
      options = [
        "rw"
        "noatime"
      ];
    };

    environment.etc."tmpfiles.d/home-disks.conf".text = ''
      d /media/DataLinux 0770 darkside users -
      d /media/1TB 0770 darkside users -
      d /media/Synology 0770 darkside users -
    '';

  };

}
