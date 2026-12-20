# ~/nixos-config/modules/base.nix
{ config, pkgs, ... }: {
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
  time.timeZone = "America/Los_Angeles";

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };
  services.blueman.enable = true;

  environment.systemPackages = with pkgs; [
    git
    vim
    htop
    ripgrep
  ];

  system.stateVersion = config.system.stateVersion;
}
