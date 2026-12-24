{
  description = "NixOS + Niri (Darkside)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.11";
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

    keyboard-center = {
      url = "git+https://altlinux.space/dark-siders/keyboard-control";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    portproton = {
      url = "git+https://altlinux.space/dark-siders/portprotonqt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nothing-x.url = "git+https://altlinux.space/dark-siders/Nothing-X-Noctalia.git";

  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      stylix,
      nothing-x,
      nix-flatpak,
      portproton,
      keyboard-center,
      ...
    }@inputs:

    let
      lib = nixpkgs.lib;

      # ── автообнаружение хостов ──
      hostEntries = builtins.readDir ./hosts;

      # игнорируем служебные папки, если появятся
      ignoredHosts = [
        "common"
        "generated"
      ];

      hostNames = lib.filter (
        name:
        hostEntries.${name} == "directory"
        && !(lib.elem name ignoredHosts)
        && builtins.pathExists ./hosts/${name}/meta.nix
      ) (builtins.attrNames hostEntries);

      getMeta = name: import ./hosts/${name}/meta.nix;

      mkHost =
        name:
        let
          meta = getMeta name;

          username = meta.userName or "darkside";
          hostname = meta.hostName or name;
          diskEnable = meta.diskEnable or true;
          gpuType = meta.gpuType or "amd";
          role = meta.role or "desktop";
          timeZone = meta.timeZone or "Europe/Moscow";
          defaultLocale = meta.defaultLocale or "ru_RU.UTF-8";
          system = meta.system or "x86_64-linux";
          gitName = meta.gitName or "user";
          gitEmail = meta.gitEmail or "user@test.com";
          portprotonEnable = meta.portprotonEnable or false;

          # Инициализируем unstable-пакеты под систему хоста
          pkgs-unstable = import inputs.nixpkgs-unstable {
            inherit system;
            config.allowUnfree = true;
          };
        in
        nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit
              inputs
              username
              gpuType
              role
              timeZone
              defaultLocale
              portprotonEnable
              pkgs-unstable
              ;
          };

          modules = [
            # host-specific (hardware, disk, gaming...)
            ./hosts/${name}

            # общие
            ./configuration.nix
            ./modules/gpu_drivers # ← выбор GPU по gpuType

            nix-flatpak.nixosModules.nix-flatpak
            home-manager.nixosModules.home-manager
            stylix.nixosModules.stylix
            keyboard-center.nixosModules.default

            {
              my.disk.enable = diskEnable;
              networking.hostName = hostname;

              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = {
                  inherit
                    username
                    inputs
                    timeZone
                    defaultLocale
                    role
                    gitName
                    gitEmail
                    pkgs-unstable
                    ;
                };
                users.${username} = import ./home.nix;
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = lib.genAttrs hostNames mkHost;

      # --- форматирование всех .nix файлов проекта через официальный nixfmt ---
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
    };
}
