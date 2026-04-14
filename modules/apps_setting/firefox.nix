{config,pkgs, ...}:
{


    programs.firefox.enable = true;
    programs.firefox.languagePacks = [ "ru" "en-US" ];


    programs.firefox.policies = {

        DisableTelemetry = true;
        Homepage = {
        URL= "https://google.com";
        StartPage = "homepage";
             };



 Preferences = {
"privacy.trackingprotection.enabled" = true;
    "sidebar.verticalTabs" = true;
    "browser.tabs.verticalTabs" = true;
    "sidebar.revamp" = true;
    "intl.locale.requested" = "ru";
    "browser.search.region" = "ru";
    "distribution.searchplugins.defaultLocale" = "ru";

};



    RequestedLocales = [ "ru" ];
# environment.variables = { 
#     LANGUAGE = "ru_RU.UTF-8";
#         LC_ALL = "ru_RU.UTF-8";
#         };

        ExtensionSettings = {
           "*" = {
            installation_mode = "blocked";  };
  # Id find to : about:debugging#/runtime/this-firefox
    #dark reader
        # "addon@darkreader.org" = {
        #     installation_mode = "force_installed"; 
        #     install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
        # };



    #adguard
        "adguardadblocker@adguard.com" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/adguard-adblocker/latest.xpi";
        };


    #gruvbox_material_theme 
        "{21ab01a8-2464-4824-bccb-6db15659347e}" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/gruvbox-material-soft-theme/latest.xpi";
        };
    #smartproxy
        "smartproxy@salarcode.com" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/smartproxy/latest.xpi";
        };


    #tampermonkey
        "firefox@tampermonkey.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/tampermonkey/latest.xpi";
        };
    #twp- tranlator
        "{036a55b4-5e72-4d05-a06c-cba2dfcc134a}" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/traduzir-paginas-web/latest.xpi";
        };

    
    #obsidian-webClips
        "clipper@obsidian.md" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/web-clipper-obsidian/latest.xpi";
        };


    #LoStFilm
        "dev@lostfilm.tv" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/lostfilm-tv-официальный-плагин/latest.xpi";
        };


    #VoiceOverTranslation
        "vot-extension@firefox" = {
            installation_mode = "force_installed";
            install_url = "https://github.com/ilyhalight/voice-over-translation/releases/download/1.11.5/vot-extension-firefox-1.11.5.xpi";
        };


       }; # end Extension Settings

         }; # End Polices

 
} ## end Config File
