{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };
  outputs = inputs@{nixpkgs, ...}:
  let
    supportedSystems = nixpkgs.lib.systems.flakeExposed;
    mkOutputs =
      { perSystem ? _: { }
      , topLevel ? { }
      , systems ? supportedSystems
      }: builtins.zipAttrsWith
        (_: builtins.foldl' (a: b: a // b) { })
        (builtins.map (sys: builtins.mapAttrs (_: value: { ${sys} = value; }) (perSystem sys)) systems)
        // (topLevel);
    haskellOverlay = pkgs: self: super:
    let
      lib = pkgs.haskell.lib.compose;

    in rec {
      aeson-optics = lib.doJailbreak (self.callPackage ./pkgs/aeson-optics.nix { });
      algebraic-path = self.callPackage ./pkgs/algebraic-path.nix { };
      dhall-json = lib.doJailbreak (self.callPackage ./pkgs/dhall-json.nix { });
      fx = lib.dontCheck (self.callPackage ./pkgs/fx.nix { });
      hasql = self.callPackage ./pkgs/hasql.nix { };
      hasql-mapping = self.callPackage ./pkgs/hasql-mapping.nix { };
      hasql-pool = self.callPackage ./pkgs/hasql-pool.nix { };
      hasql-th = self.callPackage ./pkgs/hasql-th.nix { };
      hasql-transaction = self.callPackage ./pkgs/hasql-transaction.nix { };
      lawful-conversions = self.callPackage ./pkgs/lawful-conversions.nix { };
      postgresql-binary = self.callPackage ./pkgs/postgresql-binary.nix { };
      testcontainers = self.callPackage ./pkgs/testcontainers.nix { };
      testcontainers-postgresql = self.callPackage ./pkgs/testcontainers-postgresql.nix { };
      text-builder-lawful-conversions = self.callPackage ./pkgs/text-builder-lawful-conversions.nix { };
      text-builder-time = self.callPackage ./pkgs/text-builder-time.nix { };

      postgresql-syntax = self.callPackage ./pkgs/postgresql-syntax.nix {};

      syntactic-class = self.callPackage ./pkgs/syntactic-class.nix {};
      relations = self.callPackage ./pkgs/relations.nix {};
      pgenie-gen = lib.dontCheck (self.callPackage ./pkgs/pgenie-gen.nix {});
      dhall = self.callPackage ./pkgs/dhall.nix {};
      hasql-dev = self.callPackage ./pkgs/hasql-dev.nix {};
      pgenie = lib.dontCheck (self.callPackage ./pkgs/pgenie.nix {});
    };
  in mkOutputs {
    systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin"];
    perSystem = system:
    let pkgs = import nixpkgs {
      inherit system;
      overlays = [
        (self: super: {
          haskellPackages = super.haskellPackages.override {
            overrides = haskellOverlay self;
          };
        })
      ];
    };
    in {
      packages.haskellPackages = pkgs.haskellPackages;
      packages.pgenie = pkgs.haskellPackages.pgenie;
      devShells.default = pkgs.mkShell {
      };
    };
  };
}
