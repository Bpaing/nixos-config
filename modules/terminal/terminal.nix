# ./modules/terminal/terminal.nix
{ self, ... }:
let
  inherit (self.modules) homeManager;
in {
  flake.modules.homeManager.terminal = { pkgs, ... }: {
    imports = [
      homeManager.nvf
      homeManager.ghostty
      homeManager.fastfetch
      homeManager.tmux
      homeManager.nh
      homeManager.yazi
      homeManager.lazygit
      homeManager.zoxide
    ];
    home.packages = with pkgs; [
      cmatrix
      cava
    ];
  };
}
