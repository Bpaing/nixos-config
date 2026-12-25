# ./modules/home-manager/terminal/nvf.nix
{ inputs, pkgs, ...}: {
  home.packages = [
    inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
