{
  description = "Anker Launcher from the official AnkerGames AppImage";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: rec {
        anker-launcher = pkgs.callPackage ./package.nix { };
        default = anker-launcher;
      });

      overlays.default = final: _prev: {
        anker-launcher = final.callPackage ./package.nix { };
      };
    };
}
