# ./modules/desktop-environment/de.nix
{ self, ... }:
let
  inherit (self.modules) nixos;
in {
  flake.modules.nixos.desktop-environment = {
    imports = [
      nixos.noctalia
      nixos.umbriel
    ];
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };
  };
}
