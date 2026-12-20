# ~/nixos-config/flake.nix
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
          ./modules/base.nix
          ./modules/hhkb.nix
          #./modules/entertainment.nix
          #./modules/video-editing.nix
          ./hosts/${host}/configuration.nix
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

