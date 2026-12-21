# ./modules/nixos/entertainment.nix
{ config, lib, pkgs, ... }:
let
  cfg = config.my.bundles.entertainment;
in {
  options.my.bundles.entertainment.enable =
    lib.mkEnableOption "entertainment/social apps";
  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      vesktop #discord
      spotify
    ];

    # enable local file discovery in spotify
    networking.firewall.allowedTCPPorts = [ 57621 ];
  };

}

