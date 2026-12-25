# ./hosts/laptop/home.nix
{ ... }: {
  programs.plasma = {
    enable = true;

    kscreenlocker = {
      lockOnResume = true;
      timeout = 15;
    };
  };
}
