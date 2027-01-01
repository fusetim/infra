# infra

"Retour aux sources", after a long journey testing NixOS, OpenSUSE MicroOS, Fedora bootc variants, and even Kubernetes distributions such as k0s, k3s and Talos Linux, at the end, it 
seems the only realistic solution for me is to use NixOS.

While NixOS and Podman Quadlet is still not a perfect marriage, [quadlet-nix](https://github.com/mirkolenz/quadlet-nix) has made significant progres compared to [Arion](https://github.com/hercules-ci/arion) approch and the simpler [home-manager](https://github.com/nix-community/home-manager) approach.

Moreover, NixOS has the advantage of being very flexible while staying easy to update and manage, without the need for small adjustments and tweaks that are often required with other distributions.

[bootc](https://bootc.dev) might win me in the long run, but for now, it is still a lot easier to manage a read-only NixOS system with Nix flakes and modules than it is to manage multiple machines with a single (or multiple) Containerfiles.

Clearly AI has changed the Internet landscape, and it is now difficult to confidently host a service without managing it a little bit every now and then. Ended is the time where you could just set up a server and forget about it for years. Now, you need to be able to update your system and services quickly and easily, without having to worry about breaking things.
NixOS is my solution to this problem.

## NixOS server

The initial headless server is `atlas`, declared in `flake.nix`. Its configuration is split by responsibility:

```text
hardware/atlas.nix       Machine hardware and platform
disk/atlas.nix           Disko partition and filesystem layout
hosts/atlas/default.nix  Host-specific settings and module imports
users/admin.nix          Admin account and SSH authorized key
services/openssh.nix     OpenSSH policy
```

Before installing, update `disk/atlas.nix` to the target disk from `/dev/disk/by-id/` and review `hardware/atlas.nix` for the machine. The admin key in `users/keys/admin.pub` is the current local `id_ed25519.pub`; replace it if that is not the key you intend to use. `system.stateVersion` in the host module should be set to the NixOS release used for the first installation and then kept unchanged.

From NixOS installation media, with this repository available in the current directory and flakes enabled:

```bash
sudo nix run github:nix-community/disko -- --mode disko --flake .#atlas
sudo nixos-install --flake .#atlas
```

**Warning:** Disko will erase and repartition the configured device. Verify the device path before running it. The admin account has passwordless sudo and SSH password authentication is disabled; access is through the configured public key.

To validate or build the configuration without installing it:

```bash
nix flake check
nix build .#nixosConfigurations.atlas.config.system.build.toplevel
```