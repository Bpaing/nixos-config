# ./modules/desktop-environment/packages/niri.nix
{ inputs, ... } : {
  flake.modules.nixos.niri = { pkgs, lib, ... } : {
    nixpkgs.overlays = [ inputs.niri.overlays.niri ];
    services.displayManager.defaultSession = lib.mkForce "niri";
    programs.niri = {
      enable = true;
    };
    environment.systemPackages = with pkgs; [
      xwayland-satellite # Needed for X11 apps in Niri
    ];
  };
}

