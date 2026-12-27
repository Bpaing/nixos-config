# ./modules/core/diagnostics.nix
{ ... }: {
  flake.modules.nixos.diagnostics = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      btop
      nvtop
      lact
    ];
  };
}
