{
  description = "Nixos Darkside Niri Flake";
inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
##  Добавляем Flatpak
    nix-flatpak.url = "github:gmodena/nix-flatpak";
## Для подключения Home-Manager, или использовать ветку master (26.05) или указать релиз нужной ветки
    home-manager.url = "github:nix-community/home-manager/release-25.05"; 
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

  };

  outputs = { self, nixpkgs, home-manager, nix-flatpak, ... } @ inputs: {
    nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        nix-flatpak.nixosModules.nix-flatpak
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          # Тут НЕ должно быть лишних ';' перед закрытием скобок
        }
      ];
    };
  };
  



}
