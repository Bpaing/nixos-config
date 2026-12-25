# ./hosts/laptop/home.nix
{ ... }: {
  programs.plasma = {
    enable = true;

    kscreenlocker = {
      lockOnResume = true;
      timeout = 15;
    };

    inputs.touchpads = [
      {
        enable = true;
        name = "PIXA3854:00 093A:0274 Touchpad";
        vendorId = "2362";
        productId = "628";
        naturalScroll = true;
      }
    ];
  };
}
