# ./flake.nix
{
  description = "Capability-based NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      mkHost = host: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/${host}/configuration.nix
          ./modules/nixos
          ./modules/home-manager
          home-manager.nixosModules.home-manager
        ];
      };
    in {
      nixosConfigurations = {
        desktop = mkHost "desktop";
        #laptop  = mkHost "laptop";
        #server  = mkHost "server";
      };
    };
}
