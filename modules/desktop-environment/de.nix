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
  };
}
