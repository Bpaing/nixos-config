# ./modules/apps/backup.nix

# Tools for data backup locally and on cloud.
{ ... }: {
  flake.modules.nixos.backup = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      restic
      rclone
      rsync
    ];
  };
}
