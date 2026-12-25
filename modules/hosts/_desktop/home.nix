# ./hosts/desktop/home.nix
{ ... }: {
  programs.plasma = {
    enable = true;

    kscreenlocker = {
      # Disable automatic locking after idle (set to `null` or `0` depending on your plasma-manager revision)
      lockOnResume = true;
      timeout = 0;
    };
  };
}
