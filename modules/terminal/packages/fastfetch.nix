# ./modules/terminal/packages/fastfetch.nix
{ ... }: {
  flake.modules.homeManager.fastfetch = { ... }: {
    programs.bash.enable = true;
    programs.fastfetch = {
      enable = true;
    };

    home.shellAliases = {
      ff = "fastfetch";
    };
  };
}
