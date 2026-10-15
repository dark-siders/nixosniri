{ ... }:

{
  #--- Keyboard-Center: пакет (kbc + GUI) и доступ к hidraw без sudo
  programs.keyboard-center.enable = true;

  # Группа plugdev и вхождение юзера в неё уже заданы глобально:
  # users.groups — в модуле keyboard-center, extraGroups — в modules/core/userset.nix
  #
  # Пакетные udev-правила (services.udev.packages) отключены: в текущей
  # версии 0.4.0 в них опечатка ATTR{} вместо ATTRS{}. Совпадение по ATTR{}
  # на SUBSYSTEM=="hidraw" не срабатывает никогда (у hidraw нет своего
  # idVendor — он лежит в USB-родителе), правило молча игнорируется.
  # Ниже рабочий вариант. Когда фикс ATTRS{} попадёт в репозиторий
  # keyboard-control, enableUdevRules можно вернуть в true,
  # а блок extraRules удалить.
  programs.keyboard-center.enableUdevRules = false;

  services.udev.extraRules = ''
    # AULA F75 / F99 (все ревизии: 004b..010c) и ресивер 3554:fa09
    ACTION=="add", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="258a", MODE="0664", GROUP="plugdev", TAG+="uaccess", TAG+="udev-acl"
    ACTION=="add", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3554", MODE="0664", GROUP="plugdev", TAG+="uaccess", TAG+="udev-acl"
    # Ajazz AK820 Pro (0c45:* и 0328:*)
    ACTION=="add", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", MODE="0664", GROUP="plugdev", TAG+="uaccess", TAG+="udev-acl"
    ACTION=="add", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0328", MODE="0664", GROUP="plugdev", TAG+="uaccess", TAG+="udev-acl"
  '';
}
