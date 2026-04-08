{config, pkgs, ...}:

{

nix.settings = {
    substituters = [
        "https://mirror.yandex.ru/nixos/"
        "https://cache.nixos.org/"

];
    trusted-substituters = [
    "https://mirror.yandex.ru/nixos/"


    ];
    trusted-public-keys = [
    "cache.nixos.org-1:6NCHdD59X431o0GWypMrAURkbJ16ZPMQFFGspcDShjY="
    ];
    
    };
 }


