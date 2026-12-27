# ./modules/terminal/pkgs/nh.nix
{ ... }: {
  flake.modules.homeManager.nh = { pkgs, ... }: {
    home.packages = with pkgs; [
      nh
    ];
  };
}
