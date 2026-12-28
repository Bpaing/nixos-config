# ./modules/desktop-environment/noctalia-template.nix
{ config, lib, ... }:
let
  hmProgram = config.programs;
  builtinMap = {
    # cava = hmProgram.cava.enable or false;
    umbriel = hmProgram.umbriel.enable or false;
    btop = hmProgram.btop.enable or false;
    # luciole = hmProgram.luciole.enable or false;
    ghostty = hmProgram.ghostty.enable or false;
  };

  communityMap = {
    # spicetify-noctalia = false;
    pywalfox = hmProgram.firefox.enable or false;
    neovim = true; # TBD figure out how to evaluate when nvf config is installed 
    # steam = hmProgram.steam.enable or false;
    fastfetch = hmProgram.fastfetch.enable or false;
    # qbittorrent = false;
    lazygit = hmProgram.lazygit.enable or false;
    tmux = hmProgram.tmux.enable or false;
    yazi = hmProgram.yazi.enable or false;
  };

  enabledIds =
    mapSet: lib.attrNames (lib.filterAttrs (_: enabled: enabled) mapSet);

  builtinIds = enabledIds builtinMap;
  communityIds = enabledIds communityMap;
in {
  programs.noctalia.settings.theme.templates = {
    enable_builtin_templates = lib.mkDefault (builtinIds != [ ]);
    enable_community_templates = lib.mkDefault (communityIds != [ ]);
    builtin_ids = builtinIds;
    community_ids = communityIds;
  };
}
