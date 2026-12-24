# --- Настройки Bluetooth ---
{ config, pkgs, ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Enable = "Source,Sink,Media,Socket";
      };
    };
  };
  services.blueman.enable = true;

  # Кастомные настройки WirePlumber для Bluetooth
  environment.etc = {
    "wireplumber/bluetooth.lua.d/51-bluez-config.lua".text = ''
      bluez_monitor.rules = {
        {
          matches = {{ "bluez.device", "*" }},
          apply_properties = {
            ["bluez5.auto-connect"] = {"hfp_hs", "hsp_hs", "a2dp_sink"},
            ["bluez5.codecs"] = {"sbc", "aac", "aptx", "ldac"},
            ["bluez5.msbc-support"] = true,
            ["bluez5.hw-volume"] = "auto"
          }
        }
      }
    '';
  };
}
