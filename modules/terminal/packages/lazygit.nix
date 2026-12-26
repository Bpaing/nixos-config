# ./modules/terminal/packages/lazygit.nix
{ ... }: {
  flake.modules.homeManager.lazygit = { pkgs, ... }: {
    home.packages = with pkgs; [
      lazygit
    ];

    home.shellAliases = {
      lg = "lazygit";
    };
  };
}
