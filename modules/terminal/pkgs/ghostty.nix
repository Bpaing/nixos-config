# ./modules/terminal/pkgs/ghostty.nix
{ ... }: {
  flake.modules.homeManager.ghostty = { pkgs, ... }: {
    home.packages = with pkgs; [
      ghostty
    ];
  };
}
