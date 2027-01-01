# ./modules/desktop-environment/noctalia-template.nix
{ config, lib, osConfig ? null, ... }:
let
  hmPrograms = config.programs or { };
  hmPkgs = config.home.packages or [ ];

  osPrograms =
    if osConfig != null then (osConfig.programs or { }) else { };
  osPkgs =
    if osConfig != null then (osConfig.environment.systemPackages or [ ]) else [ ];

  isProgEnabled = progSet: name:
    lib.attrByPath [ name "enable" ] false progSet;

  hasPkg = pkgList: name:
    lib.any (p: (p.pname or p.name or "") == name) pkgList;

  isInstalled = name:
    (isProgEnabled hmPrograms name)
    || (isProgEnabled osPrograms name)
    || (hasPkg hmPkgs name)
    || (hasPkg osPkgs name);

  builtinMap = {
    cava = isInstalled "cava";
    umbriel = isInstalled "umbriel";
    btop = isInstalled "btop";
    luciole = isInstalled "luciole";
    ghostty = isInstalled "ghostty";
  };

  communityMap = {
    spotifast = isInstalled "spotifast";
    pywalfox = isInstalled "firefox";
    neovim = true; #TBD figure out how to enable from a standalone nvf package 
    discord = (isInstalled "discord") || (isInstalled "vesktop");
    steam = (isProgEnabled osPrograms "steam") || (hasPkg osPkgs "steam");
    fastfetch = isInstalled "fastfetch";
    # qbittorrent = false;
    lazygit = isInstalled "lazygit";
    tmux = isInstalled "tmux";
    yazi = isInstalled "yazi";
    starship = isInstalled "starship";
    papirus-icons = isInstalled "papirus-icon-theme";
  };

  enabledIds =
    mapSet: lib.attrNames (lib.filterAttrs (_: enabled: enabled) mapSet);

  builtinIds = enabledIds builtinMap;
  communityIds = enabledIds communityMap;
in
{
  programs.noctalia.settings.theme.templates = {
    enable_builtin_templates = lib.mkDefault (builtinIds != [ ]);
    enable_community_templates = lib.mkDefault (communityIds != [ ]);
    builtin_ids = builtinIds;
    community_ids = communityIds;
  };
}
