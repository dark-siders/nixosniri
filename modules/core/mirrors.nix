{ config, pkgs, ... }:

{
  nix.settings = {
    # Список серверов, где Nix будет искать готовые бинарные кэши (в порядке приоритета)
    substituters = [
      "https://cache.nixos.kz"
      "https://cache.nixos.org/"
      "https://mirror.yandex.ru/nixos/" # Оставляем как резервный
    ];

    # Разрешаем использовать эти зеркала пользователям вне root (если необходимо)
    trusted-substituters = [
      "https://cache.nixos.kz"
      "https://mirror.yandex.ru/nixos/"
    ];

    # Ключи для проверки подлинности пакетов с зеркал
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0GWypMrAURkbJ16ZPMQFFGspcDShjY="
      "cache.nixos.kz:f/6AlnoG967+HIKRMDXcoL8S6YvILX0Z6VshEofROgE=" # Публичный ключ казахстанского зеркала
    ];
  };
}
