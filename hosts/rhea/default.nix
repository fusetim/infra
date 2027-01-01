{ ... }:
{
  imports = [
    # Hardware
    ../../hardware/raspberry-pi-3b-plus.nix
    ./disk.nix
    #./disko.nix
    # Services
    ../../services/openssh.nix
    # Users
    ../../users/fusetim.nix
  ];

  networking.hostName = "rhea";
  networking.useDHCP = true;

  time.timeZone = "Europe/Paris";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.11";
}