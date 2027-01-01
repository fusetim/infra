{ ... }:
{
  disko.devices.disk.main = {
    type = "disk";
    device = "/dev/mmcblk0";
    imageSize = "4G";
    content = {
      type = "gpt";
      partitions = {
        ESP = {
          size = "1G";
          type = "EF00";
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

  boot.growPartition = true;
  fileSystems."/".autoResize = true;

  # Managed by NixOS instead of disko so that changing `size` recreates the file.
  swapDevices = [
    {
      device = "/swap/swapfile";
      size = 1 * 1024;
    }
  ];
  # The swapfile does not fit into the image, so it is created after the root is grown.
  systemd.services.mkswap-swap-swapfile.after = [ "systemd-growfs-root.service" ];
}