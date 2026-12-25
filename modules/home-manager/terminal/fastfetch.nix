# ./modules/home-manager/terminal/fastfetch.nix
{ ... }: {
  programs.bash.enable = true;
  programs.fastfetch = {
    enable = true;
  };

  home.shellAliases = {
    ff = "fastfetch";
  };
}
