# ./modules/apps/spotify.nix
{ ... }: {
  flake.modules.nixos.spotify = { config, pkgs, ... }: {
    # Enable local file discovery (57621) and spotifast (8989) ports
    networking.firewall.allowedTCPPorts = [ 57621 8989 ];

    # Required for Spotify Soloist binary to execute
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        libpulseaudio
        stdenv.cc.cc.lib
      ];
    };

    home-manager.users.${config.my.username} = {
      home.packages = with pkgs; [
        spotifast
      ];
    };
  };
}
