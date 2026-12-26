# ./modules/terminal/packages/nh.nix
{ ... }: {
  flake.modules.homeManager.nh = { pkgs, ... }: {
    home.packages = with pkgs; [
      nh
    ];
  };
}
