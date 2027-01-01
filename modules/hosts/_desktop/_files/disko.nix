{
  disko.devices = {
    disk = {
      main = {
        device = "/dev/disk/by-id/<disk-id>";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            boot = {
              type = "EF02"; # grub MBR
              size = "1M";
            };
            ESP = {
              type = "EF00";
              size = "1G";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
              };
            };
            root = {
              size = "100%";
              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/";
              };
            };
          };
        };
      };

      games = {
        device = "/dev/disk/by-id/<second-disk-id>";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            games = {
              size = "100%";
              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/mnt/games";
                mountOptions = [ "nofail" "noatime" ];
              };
            };
          };
        };
      };

    };
  };
}
