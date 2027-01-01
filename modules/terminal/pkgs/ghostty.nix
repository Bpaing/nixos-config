# ./modules/terminal/pkgs/ghostty.nix
{ ... }: {
  flake.modules.homeManager.ghostty = { ... }: {
    programs.ghostty = {
      enable = true;
      settings = {
        font-family = "Iosevka Nerd Font";
        font-size = 12;
        theme = "noctalia";
      };
    };
  };
}
