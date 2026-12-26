# ./modules/hosts/laptop/_files/home.nix
{ ... }: {
  programs.plasma = {
    enable = true;

    kscreenlocker = {
      lockOnResume = true;
      timeout = 15;
    };
  };
}
