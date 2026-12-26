# ./modules/media/entertainment.nix
{ ... }: {
  flake.modules.nixos.entertainment = { config, pkgs, ... }: {
    # Enable local file discovery in Spotify
    networking.firewall.allowedTCPPorts = [ 57621 ];

    home-manager.users.${config.my.username} = {
      home.packages = with pkgs; [
        vesktop
        spotify
      ];
    };
  };
}
