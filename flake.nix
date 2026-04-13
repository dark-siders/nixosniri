{
  description = "Nixos Darkside Niri Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    ## Home-Manager add 
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follow = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... } @ inputs : {
nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = {inherit inputs; };
    modules = [./configuration.nix

    ## Home Manager module add 
    home-manager.nixModules.home-manager {
        home-manager.useGlobalPkgs = true;
        home-manager.userUserPackages = true;
    }

]; ## end outputs modules



};


  };
}
