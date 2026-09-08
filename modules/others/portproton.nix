{ lib, inputs, portprotonEnable, ... }:

# PortProtonQt из GitLab flake-входа (см. flake.nix)
# Включается на хосте через meta.nix: portprotonEnable = true;
# Для локального теста правок:
#   sudo nixos-rebuild switch --flake .#<host> \
#     --override-input portproton <путь-до-локальной-копии>

{
  environment.systemPackages =
    lib.mkIf portprotonEnable [
      inputs.portproton.packages.x86_64-linux.portprotonqt
    ];
}