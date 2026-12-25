# ./modules/terminal/packages/fastfetch.nix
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
