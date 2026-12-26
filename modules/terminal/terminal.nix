# ./modules/terminal/terminal.nix
{ self, ... }:
let
  inherit (self.modules) homeManager;
in {
  flake.modules.homeManager.terminal = {
    imports = [
      homeManager.nvf
      homeManager.ghostty
      homeManager.fastfetch
      homeManager.tmux
      homeManager.nh
      homeManager.yazi
      homeManager.lazygit
    ];

    programs.bash.enable = true;
  };
}
