# ./modules/nixos/3dprint.nix
{ config, lib, pkgs, ... }:
let
  cfg = config.my.bundles.3dprint;
in {
  options.my.bundles.3dprint.enable =
    lib.mkEnableOption "3D printing apps ";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      orca-slicer
    ];
  };
}
