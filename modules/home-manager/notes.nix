# ./modules/home-manager/notes.nix
{ config, lib, pkgs, ... }:
let
  cfg = config.my.bundles.notes;
in {
  options.my.bundles.notes.enable =
    lib.mkEnableOption "note syncing across multiple devices";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      simplenote
    ];
  };
}
