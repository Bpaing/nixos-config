# ./modules/nixos/gaming.nix
{ config, lib, pkgs, inputs, ... }:
let
  cfg = config.my.bundles.gaming;
in {
  options.my.bundles.gaming.enable =
    lib.mkEnableOption "gaming applications";

  config = lib.mkIf cfg.enable {
    # Steam
    programs.steam = {
       enable = true;
       remotePlay.openFirewall = true;
       dedicatedServer.openFirewall = true;
       localNetworkGameTransfers.openFirewall = true;
       extraCompatPackages = with pkgs; [
        proton-ge-bin
       ];
    };
  };
}
