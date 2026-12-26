# ./modules/devices/hhkb.nix
{ ... }: {
  flake.modules.nixos.hhkb = { ... }: {
    services.udev.extraRules = ''
      KERNEL=="hidraw*", ATTRS{idVendor}=="04fe", MODE="0666"
    '';
  };
}
