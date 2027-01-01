{
    description = "Minimal headless NixOS server";

    inputs = {
        disko = {
            url = "github:nix-community/disko";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
        nixos-hardware = {
            url = "github:nixos/nixos-hardware";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { nixpkgs, disko, ... }@inputs: {
        nixosConfigurations.rhea = nixpkgs.lib.nixosSystem {
            system = "aarch64-linux";
            modules = [
                disko.nixosModules.disko
                ./hosts/rhea
            ];
            specialArgs = { inherit inputs; };
        };
    };
}