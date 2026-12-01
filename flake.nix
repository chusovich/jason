{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable-small";
    nix-core = {
      url = "github:chusovich/nix-core/v2026.12.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-core, ... }: {
    nixosConfigurations.jason= nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";

      modules = [
        nix-core.nixosModules.default
        ./configuration.nix
      ];
    };
  };
}
