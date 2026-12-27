# ./modules/hosts/desktop/configuration.nix
{ self, inputs, ... }:
let
  inherit (self.modules) nixos homeManager;
in
{
  flake.nixosConfigurations.desktop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      ./_files/hardware-configuration.nix
      ./_files/game-drive.nix
      inputs.home-manager.nixosModules.home-manager

      nixos.core
      nixos.diagnostics
      nixos.browser
      nixos.zsh
      nixos.backup
      nixos.entertainment
      nixos.gaming
      nixos.hhkb

      ({ config, ... }: {
        networking.hostName = "BP-121926";
        system.stateVersion = "27.05";

        home-manager.users.${config.my.username}.imports = [
          homeManager.base
          ./_files/home.nix

          homeManager.terminal
          homeManager.media
          homeManager.notes
          homeManager.bitwarden
          homeManager._3dprint
        ];
      })
    ];
  };
}
