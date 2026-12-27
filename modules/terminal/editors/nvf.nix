# ./modules/terminal/editors/nvf.nix
{ inputs, ... }: {
  # Standalone package (for `nix run .`, `nix build .`, or non-NixOS systems)
  perSystem = { pkgs, ... }: {
    packages.default = (inputs.nvf.lib.neovimConfiguration {
      inherit pkgs;
      modules = [ ./_nvf-configuration.nix ];
    }).neovim;
  };

  # Home Manager aspect that installs the standalone package
  flake.modules.homeManager.nvf = { pkgs, ... }: {
    home.packages = [
      inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.wl-clipboard # ensure system clipboard is accessible by nvim
    ];
    home.sessionVariables.EDITOR = "nvim";
  };
}
