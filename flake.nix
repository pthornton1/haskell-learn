{
  description = "A practical Haskell learning course";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          haskell = pkgs.haskellPackages;
        in {
          default = pkgs.mkShell {
            packages = [
              (haskell.ghcWithPackages (p: with p; [ hspec mtl aeson async ]))
              haskell.cabal-install
              haskell.haskell-language-server
              haskell.ghcid
              haskell.fourmolu
              pkgs.direnv
            ];
          };
        });
    };
}

