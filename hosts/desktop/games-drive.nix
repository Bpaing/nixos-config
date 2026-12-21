# ./hosts/desktop/games-drive.nix
# NOTE: Reformatting the drive/partition generates a new filesystem UUID,
# so update `device` below before rebuilding. use uuid, not partuuid.
#
# Commands to inspect UUIDs & verify the mount:
#   lsblk -o NAME,FSTYPE,UUID,PARTUUID,MOUNTPOINT
#   blkid -s UUID -o value /dev/nvme1n1p1
#   findmnt /mnt/games

{ config, lib, ... }:
let
  user = config.my.username;
  enabled = config.my.bundles.gaming.enable or true;
in {
  config = lib.mkIf enabled {
    fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/aa52bd81-2f95-4fbe-92bf-5897bc85b03d";
    fsType = "ext4";
    options = [ "rw" "noatime" "nofail" ];
    };

    # Declaratively set ownership and permissions on /mnt/games
    systemd.tmpfiles.rules = [
      "d /mnt/games 0755 ${config.my.username} users -"
    ];
  };
}
