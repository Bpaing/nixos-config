# ./flake.nix
{
  description = "Dendritic NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    nvf.url = "github:notashelf/nvf";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
  };

  outputs = inputs@{ flake-parts, import-tree, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      imports = [
        inputs.flake-parts.flakeModules.modules
        (import-tree ./modules)
      ];
  };
  /*
  outputs = { self, nixpkgs, home-manager, nixos-hardware, nvf, ... }@inputs:
    let
      mkHost = { host, extraModules ? [ ] }: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/${host}/configuration.nix
          ./modules/nixos
          ./modules/home-manager
          home-manager.nixosModules.home-manager
        ] ++ extraModules;
      };
    in {
      nixosConfigurations = {
        desktop = mkHost {
          host = "desktop";
        };
        laptop  = mkHost {
          host = "laptop";
          extraModules = [
            nixos-hardware.nixosModules.framework-13-7040-amd
          ];
        };
        #server  = mkHost "server";
      };

      packages."x86_64-linux".default =
        (nvf.lib.neovimConfiguration {
          pkgs = nixpkgs.legacyPackages."x86_64-linux";
          modules = [ ./modules/nvf-configuration.nix ];
        }).neovim;
    };
  */
}
