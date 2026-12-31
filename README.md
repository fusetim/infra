# infra

"Retour aux sources", after a long journey testing NixOS, OpenSUSE MicroOS, Fedora bootc variants, and even Kubernetes distributions such as k0s, k3s and Talos Linux, at the end, it 
seems the only realistic solution for me is to use NixOS.

While NixOS and Podman Quadlet is still not a perfect marriage, [quadlet-nix](https://github.com/mirkolenz/quadlet-nix) has made significant progres compared to [Arion](https://github.com/hercules-ci/arion) approch and the simpler [home-manager](https://github.com/nix-community/home-manager) approach.

Moreover, NixOS has the advantage of being very flexible while staying easy to update and manage, without the need for small adjustments and tweaks that are often required with other distributions.

[bootc](https://bootc.dev) might win me in the long run, but for now, it is still a lot easier to manage a read-only NixOS system with Nix flakes and modules than it is to manage multiple machines with a single (or multiple) Containerfiles.

Clearly AI has changed the Internet landscape, and it is now difficult to confidently host a service without managing it a little bit every now and then. Ended is the time where you could just set up a server and forget about it for years. Now, you need to be able to update your system and services quickly and easily, without having to worry about breaking things.
NixOS is my solution to this problem.