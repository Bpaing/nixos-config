# ~/nixos-config/hosts/desktop/hhkb.nix
{ ... }: {
  # HHKB keyboard WebHID udev rule
  services.udev.extraRules = ''
    KERNEL=="hidraw*", ATTRS{idVendor}=="04fe", MODE="0666"
  '';
}
