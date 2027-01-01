{ ... }:
{
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/e474f0a9-62fd-4047-9564-9b545dd62b0c";
      fsType = "ext4";
      autoResize = true;
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/3D5B-985F";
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