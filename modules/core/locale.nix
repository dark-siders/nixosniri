{ config, pkgs, lib, timeZone ? "Europe/Moscow", defaultLocale ? "ru_RU.UTF-8", ... }:

{
  time.timeZone = timeZone;

  i18n.defaultLocale = defaultLocale;

  i18n.extraLocaleSettings = {
    LC_ADDRESS        = defaultLocale;
    LC_IDENTIFICATION = defaultLocale;
    LC_MEASUREMENT    = defaultLocale;
    LC_MONETARY       = defaultLocale;
    LC_NAME           = defaultLocale;
    LC_NUMERIC        = defaultLocale;
    LC_PAPER          = defaultLocale;
    LC_TELEPHONE      = defaultLocale;
    LC_TIME           = defaultLocale;
  };
}
