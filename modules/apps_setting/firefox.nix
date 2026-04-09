{config, pkgs, ...}:
{
    programs.firefox.enable = true;
    programs.firefox.policies = {
        DisableTelemetry = true;
        Homepage = {
        URL= "https://google.com";
        StartPage = "homepage";
             };


Preferences = {"privacy.trackingprotection.enabled" = true;};


        ExtensionSettings = {
           "*" = {
            installation_mode = "blocked";  };
  # Id find to : about:debugging#/runtime/this-firefox
        #dark reader
        "addon@darkreader.org" = {
            installation_mode = "force_installed";
             
            # install_url = "https://https://addons.mozilla.org/en-US/firefox/addon/darkreader/latest.xpi";

            install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
        };





       }; # end Extension Settings

         }; # End Polices

} ## end Config File
