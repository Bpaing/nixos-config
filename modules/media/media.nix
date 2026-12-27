# ./modules/media/media.nix
{ self, ... }:
let
  inherit (self.modules) homeManager;
in {
  flake.modules.homeManager.media = {
    imports = [
      homeManager.mpv
    ];
  };
}
