# ./modules/home-manager/3dprint.nix
{ config, lib, pkgs, ... }:
let
  cfg = config.my.bundles._3dprint;
in {
  options.my.bundles._3dprint.enable =
    lib.mkEnableOption "3D printing apps ";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      orca-slicer
    ];
  };
}
