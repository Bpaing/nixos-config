# ./modules/apps/spotify.nix
{ ... }: {
  flake.modules.nixos.spotify = { config, pkgs, ... }: {
    # Enable local file discovery in Spotify
    networking.firewall.allowedTCPPorts = [ 57621 ];

    home-manager.users.${config.my.username} = {
      home.packages = with pkgs; [
        spotify
        spicetify-cli
      ];
    };
  };
}
