{ ... }:

{

  services.gammastep = {
    enable = true;
    provider = "manual"; # или "geoclue2", но manual надежнее и не требует лишних демонов
    temperature = {
      day = 6500;
      night = 3500; # комфортный теплый оттенок (можно 3200–4000)
    };

    settings = {
      general = {
        dawn-time = "06:50-07:00"; # Возвращение в дневной свет
        dusk-time = "20:50-21:00"; # Плавное включение ночной подцветки
        adjustment-method = "wayland";
        fade = 1;
      };
    };
  };

}
