# ./flake.nix
{
  description = "Dendritic NixOS configuration";

  inputs = {
    # project infrastructure
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
    	url = "github:nix-community/disko/latest";
    	inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # desktop environment
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-official-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };
    noctalia-community-plugins = {
      url = "github:noctalia-dev/community-plugins";
      flake = false;
    };
    noctalia.url = "github:noctalia-dev/noctalia/cachix"; 
    umbriel.url = "github:noctalia-dev/umbriel/cachix"; 
    luciole.url = "github:noctalia-dev/luciole/cachix"; 
    
    
    # neovim
    nvf.url = "github:notashelf/nvf";

    #misc
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
  };

  outputs = inputs@{ flake-parts, import-tree, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      imports = [
        inputs.flake-parts.flakeModules.modules
        (import-tree ./modules)
      ];
  };
}

