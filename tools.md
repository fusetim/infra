# Tools

## age

```bash
$ age --version
1.4.0
```

## nix

```bash
$ nix --version
nix (Nix) 2.36.1
```

### Requirements

* Nix Flakes as an experimental feature (see [Nix Flakes](https://nixos.wiki/wiki/Flakes))

```bash
echo "experimental-features = nix-command flakes" | sudo tee -a /etc/nix/nix.conf
nix config show experimental-features
```

## sops

```bash
$ sops --version
sops 3.13.3 (latest)
```

