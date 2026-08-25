{
  description = "Nixos Darkside Niri Flake";
inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
###Noctalia
noctalia = {

 url = "github:noctalia-dev/noctalia-shell";
 inputs.nixpkgs.follows = "nixpkgs";
};

stylix = {
  url = "github:nix-community/stylix/release-26.05";
  inputs.nixpkgs.follows = "nixpkgs";
};

base16-schemes = {
      url = "github:tinted-theming/schemes";
      flake = false;
    };


##  Добавляем Flatpak
    nix-flatpak.url = "github:gmodena/nix-flatpak";
## Для подключения Home-Manager, или использовать ветку master (26.05) или указать релиз нужной ветки
    home-manager.url = "github:nix-community/home-manager/release-26.05"; 
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

  };

  outputs = { self, nixpkgs, home-manager, nix-flatpak, stylix, base16-schemes, ... } @ inputs:
let
    username = "darkside"; # Сменить на свое
in 
  {
    
    nixosConfigurations = {
    #LAPTOPS CONFUGURATIONS


    darkside_nb = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs username; };
      modules = [
        ./hosts/darkside_nb/hardware-configuration.nix
        ./configuration.nix
      ./hosts/darkside_nb/modules/disk_nb.nix
      ./hosts/darkside_nb/modules/intel_graphics.nix

        nix-flatpak.nixosModules.nix-flatpak
        home-manager.nixosModules.home-manager
        stylix.nixosModules.stylix
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit username inputs; };
          home-manager.users.${username} = import ./home.nix;
        }
      ];
    };

### PC CONFIGURATION FLAKE

    darkside_pc = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs username; };
      modules = [
        ./hosts/darkside_pc/hardware-configuration.nix
        ./hosts/darkside_pc/amd_graphics.nix
        ./configuration.nix
        ./hosts/darkside_pc/pc_soft.nix
        ./hosts/darkside_pc/disk_pc.nix
        ./hosts/darkside_pc/gaming.nix
      
        nix-flatpak.nixosModules.nix-flatpak
        home-manager.nixosModules.home-manager
        stylix.nixosModules.stylix
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit username inputs; };
          home-manager.users.${username} = import ./home.nix;
        }
      ];
    };


## Other Machine flakes

    };
  };
  



}
