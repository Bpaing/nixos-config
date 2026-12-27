# ./modules/terminal/pkgs/fastfetch.nix
{ ... }: {
  flake.modules.homeManager.fastfetch = { ... }: {
    programs.fastfetch = {
      enable = true;
    };

    home.shellAliases = {
      ff = "fastfetch";
    };
  };
}
