# ./modules/nixos/backup.nix
{ config, lib, pkgs, ... }:
let
  cfg = config.my.bundles.backup;
in {
  options.my.bundles.backup.enable =
    lib.mkEnableOption "local and cloud backup apps";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      rclone
      restic
    ];
  };
}
