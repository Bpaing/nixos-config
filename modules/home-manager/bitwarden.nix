# ./modules/home-manager/bitwarden.nix
{ config, lib, pkgs, ... }:
let
  cfg = config.my.bundles.bitwarden;
in {
  options.my.bundles.bitwarden.enable =
    lib.mkEnableOption "bitwarden password manager";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      bitwarden-desktop
    ];
  };
}
