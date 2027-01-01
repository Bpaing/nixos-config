# ./hosts/laptop/configuration.nix
{ self, inputs, ... }:
let
  inherit (self.modules) nixos homeManager;
in {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      ./_files/hardware-configuration.nix
      ./_files/disko.nix
      inputs.disko.nixosModules.disko
      inputs.nixos-hardware.nixosModules.framework-13-7040-amd
      inputs.home-manager.nixosModules.home-manager

      nixos.core
      nixos.desktop-environment
      nixos.diagnostics
      nixos.shell
      nixos.browser
      nixos.backup
      nixos.gaming
      nixos.spotify
      # nixos.hhkb

      ({ config, ... }: {
        networking.hostName = "BPFW2726";
        system.stateVersion = "27.05";

        # Laptop-specific hardware services
        services.fprintd.enable = true;
        services.fwupd.enable = true;
        services.libinput.touchpad.naturalScrolling = true;

        home-manager.users.${config.my.username}.imports = [
          homeManager.base
          ./_files/home.nix

          homeManager.terminal
          homeManager.media
          homeManager.notes
          homeManager.bitwarden
          homeManager.discord
          # homeManager._3dprint
        ];
      })
    ];
  };
}
