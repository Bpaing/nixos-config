# ./flake.nix
{
  description = "Capability-based NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      mkHost = host: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/${host}/configuration.nix
          ./modules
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

