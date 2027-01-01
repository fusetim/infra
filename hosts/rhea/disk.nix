{ ... }:
{
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/44444444-4444-4444-8888-888888888888";
      fsType = "ext4";
      autoResize = true;
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/2178-694E";
      fsType = "vfat";
      options = [ "fmask=0022" "dmask=0022" "umask=0077" ];
    };

  boot.growPartition = true;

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