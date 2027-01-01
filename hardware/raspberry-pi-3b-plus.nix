{ pkgs, inputs,... }:
{
    imports = [
      "${inputs.nixos-hardware}/raspberry-pi/3"
      ./common/low-end.nix
    ];

    # Raspberry boot sequence is quite different from other
    # systems, since we still want to boot using systemd-boot
    # to benefit from the integrated boot-counting.
    # Boot sequence is the following:
    # RPi EEProm bootloader -> Uboot -> Systemd-boot -> NixOS
    # boot.loader = {
    #     # Disable generic-extlinux (which uses Uboot directly)
    #     generic-extlinux-compatible.enable = false;
    #     systemd-boot.enable = true;
    #     # U-Boot cannot store variables at runtime, so it starts the default path of the ESP.
    #     # This is because the RPi cannot store any bits in NVRAM...
    #     efi.canTouchEfiVariables = false;
    # };

    boot.loader.grub.enable = false;
    boot.loader.generic-extlinux-compatible.enable = true;
    boot.loader.efi.canTouchEfiVariables = false;

    # Use the mainline kernel rather than the nixos-hardware RPi3 kernel
    # -> More up to date and already built by the upstream nixos cache.
    boot.kernelPackages = pkgs.linuxPackages;

    # The mini UART is serial1 in the mainline device tree.
    boot.kernelParams = [
      "console=ttyS1,115200n8"
      "console=tty1"
    ];

    # Rewrites boot code, U-Boot and config.txt on every switch.
    #hardware.raspberry-pi.firmware = {
    #  enable = true;
    #  # firmware, U-Boot and systemd-boot share one FAT partition, see disk.nix
    #  path = "/boot";
    #  uboot.enable = true;
    #};
    # keeps the firmware from drawing warning icons over the framebuffer of the kernel
    #hardware.raspberry-pi.configtxt.settings.all.avoid_warnings = true;

    # pass along the RPi3 device tree to use by linux kernels
    #hardware.deviceTree = {
    #    name = "broadcom/bcm2837-rpi-3-b-plus.dtb";
    #    filter = "bcm2837-rpi-3-b-plus.dtb";
    #};

    # Without an RTC, the clock boots at the systemd release date until NTP corrects it,
    # so calendar timers would fire right away. They are ordered after time-sync.target.
    # systemd.additionalUpstreamSystemUnits = [ "systemd-time-wait-sync.service" ];
    # systemd.services.systemd-time-wait-sync.wantedBy = [ "sysinit.target" ];

    environment.systemPackages = with pkgs; [
        raspberrypi-eeprom
    ];

    nixpkgs.hostPlatform = "aarch64-linux";
}