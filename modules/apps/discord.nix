# ./modules/apps/discord.nix
{ ... }: {
  flake.modules.homeManager.discord = { config, pkgs, ... }: {
    home.packages = with pkgs; [
      vesktop
    ];
  };
}
