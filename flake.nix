# ./flake.nix
{
  description = "Capability-based NixOS configuration";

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

  };

  outputs = { self, nixpkgs, home-manager, nixos-hardware, ... }@inputs:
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
    };
}
