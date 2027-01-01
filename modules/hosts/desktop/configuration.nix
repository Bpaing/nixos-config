# ./hosts/desktop/configuration.nix
{ self, inputs, ... }:
let
  inherit (self.modules) nixos homeManager;
in {
  flake.nixosConfigurations.desktop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      ./_files/hardware-configuration.nix
      ./_files/disko.nix
      inputs.disko.nixosModules.disko
      inputs.home-manager.nixosModules.home-manager

      nixos.core
      nixos.desktop-environment
      nixos.diagnostics
      nixos.shell
      nixos.browser
      nixos.backup
      nixos.gaming
      nixos.spotify
      nixos.hhkb

      ({ config, ... }: {
        networking.hostName = "BPSKY121926";
        system.stateVersion = "27.05";

        home-manager.users.${config.my.username}.imports = [
          homeManager.base
          ./_files/home.nix

          homeManager.terminal
          homeManager.media
          homeManager.notes
          homeManager.bitwarden
          homeManager.discord
          homeManager._3dprint
        ];
      })
    ];
  };
}
