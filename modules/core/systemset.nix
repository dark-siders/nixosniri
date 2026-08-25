{config, pkgs, ...}:
{

 #--- Сетевые настройки ---
#  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
# ПРОКСЯ

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";



# Всякая системная шваль

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ {from=1714; to=1764; } ];
  # networking.firewall.allowedUDPPorts = [ {from=1714; to=1764; }];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  
  # programs.mtr.enable = true;
   programs.gnupg.agent = { 
	enable = true; # Включение поддержки паролей gpg
    # enableSSHSupport = true;
   };

services.openssh.settings = {
    enable = false;
    permitRootLogin  = "no";
    passwordAuthentication = true;
};


  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).


}
