# ./modules/desktop-environment/de.nix
{ self, ... }:
let
  inherit (self.modules) nixos;
in {
  flake.modules.nixos.desktop-environment = { pkgs, ... }: {
    imports = [
      nixos.greeter
      nixos.noctalia
      nixos.umbriel
      nixos.luciole
    ];
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };

    services.gnome.gnome-keyring.enable = true;

    environment.systemPackages = with pkgs; [
      wl-clipboard
      seahorse
    ];
  };
}
