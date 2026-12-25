# ./modules/entertainment.nix
{ ... }:
{
  flake.modules.nixos.entertainment = { ... }: {
    # Enable local file discovery in Spotify
    networking.firewall.allowedTCPPorts = [ 57621 ];
  };

  flake.modules.homeManager.entertainment = { pkgs, ... }: {
    home.packages = with pkgs; [
      vesktop
      spotify
    ];
  };
}
