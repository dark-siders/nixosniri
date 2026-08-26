{
  description = "NixOS + Niri (Darkside)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak";

    base16-schemes = {
      url = "github:tinted-theming/schemes";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, home-manager, stylix, nix-flatpak, ... }@inputs:
  let
    # ── единственное место, где меняешь имя пользователя ──
    username = "darkside";

    system = "x86_64-linux";

    # Общие модули для всех машин
    commonModules = [
      ./configuration.nix

      nix-flatpak.nixosModules.nix-flatpak
      home-manager.nixosModules.home-manager
      stylix.nixosModules.stylix

      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit username inputs; };
          users.${username} = import ./home.nix;
        };
      }
    ];

    # Хелпер, чтобы не дублировать nixosSystem
    mkHost = { hostname, hostModules ? [], diskEnable ? true }:
      nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs username; };
        modules = commonModules ++ hostModules ++ [
          {
            # опциональный диск — больше не нужно комментировать строки в flake
            my.disk.enable = diskEnable;

            networking.hostName = hostname;
          }
        ];
      };
  in
  {
    nixosConfigurations = {

      # ── Ноутбук ──
      darkside_nb = mkHost {
        hostname = "darkside-nb";
        hostModules = [
          ./hosts/darkside_nb/hardware-configuration.nix
          ./hosts/darkside_nb/modules/disk_nb.nix
          ./hosts/darkside_nb/modules/intel_graphics.nix
        ];
        # diskEnable = false;  # раскомментируй, если ставишь на чужой hardware
      };

      # ── ПК ──
      darkside_pc = mkHost {
        hostname = "darkside-pc";
        hostModules = [
          ./hosts/darkside_pc/hardware-configuration.nix
          ./hosts/darkside_pc/modules/amd_graphics.nix
          ./hosts/darkside_pc/modules/disk_pc.nix
          ./hosts/darkside_pc/modules/pc_soft.nix
          ./hosts/darkside_pc/modules/gaming.nix
        ];
        # diskEnable = false;  # раскомментируй, если ставишь на чужой hardware

      };


      # Пример третьей машины (раскомментируй при необходимости):
      # work = mkHost {
      #   hostname = "work";
      #   hostModules = [
      #     ./hosts/work/hardware-configuration.nix
      #   ];
      #   diskEnable = false;
      # };
    };
  };
}
