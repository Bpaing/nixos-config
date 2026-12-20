# ./modules/gaming.nix
{ config, lib, pkgs, ... }:
let
  cfg = config.my.bundles.gaming;
in {
  options.my.bundles.gaming.enable =
    lib.mkEnableOption "gaming applications";

  config = lib.mkIf cfg.enable {
    # Steam
    programs.steam = {
       enable = true;
    };
  };
}
