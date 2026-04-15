{ pkgs, inputs, ... }:
{
  # install package
  environment.systemPackages = with pkgs; [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
  nix.settings = {
  substituters = [ "https://noctalia.cachix.org" ];
  trusted-public-keys = [ "noctalia.cachix.org-1:9E54nizD29pXvSAnR5I2O/49TIdmI9LpLpWzXyI0S9U=" ];
};
}
