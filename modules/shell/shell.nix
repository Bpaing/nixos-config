# ./modules/shell/shell.nix
{ self, ... }:
let
  inherit (self.modules) nixos;
in {
  flake.modules.nixos.shell = { ... }: {
    imports = [
      nixos.zsh
      nixos.starship
    ];
  };
}
