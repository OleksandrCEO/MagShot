# flake.nix

{
  description = "MagShot - Spectacle region screenshot, copied to the clipboard as a file";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs = { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ];
    in
    {
      packages = forAllSystems (system: {
        default = import ./default.nix { pkgs = nixpkgs.legacyPackages.${system}; };
      });
    };
}
