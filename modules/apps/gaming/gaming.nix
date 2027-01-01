# ./modules/apps/gaming/gaming.nix
{ ... }: {
  flake.modules.nixos.gaming = { pkgs, ... }: {
    programs.steam = {
      enable = true;
      package = pkgs.steamWithMillennium;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
