# ./modules/terminal/pkgs/zoxide.nix
{ ... }: {
  flake.modules.homeManager.zoxide = { ... }: {
    programs.zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
