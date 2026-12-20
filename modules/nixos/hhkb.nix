# ./modules/nixos/hhkb.nix
{ config, lib, pkgs, ... }:
let
    cfg = config.my.bundles.hhkb;
in {
    options.my.bundles.hhkb.enable =
    lib.mkEnableOption "hhkb config";

    config = lib.mkIf cfg.enable {
        # HHKB keyboard WebHID udev rule
        services.udev.extraRules = ''
        KERNEL=="hidraw*", ATTRS{idVendor}=="04fe", MODE="0666"
        '';
    };
}
