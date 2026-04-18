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

      sources = {
        dhall-haskell = builtins.fetchGit {
          url =- "https://github.com/nikita-volkov/dhall-haskell";
          rev ="c3264e5ed34566b66badb301211847ac4f78e697";
          #subdirs: [dhall]
        };
        hasql-dev = builtins.fetchGit {
          url = "https://github.com/nikita-volkov/hasql-dev";
          rev = "76d8faaa706872e0fe9b1036aa011edd2eb9d0ed";
        };
        relations = builtins.fetchGit {
          url = "https://github.com/nikita-volkov/relations";
          rev = "fac9e0445677a6493f1954f491921c5a7442cd58";
        };
        syntactic-class = builtins.fetchGit {
          url = "https://github.com/nikita-volkov/syntactic-class";
          rev = "b74373863e8bb0ef9877e0cd8dad5a3128d31818";
        };
        pgenie-gen = builtins.fetchGit {
          url = "https://github.com/pgenie-io/gen-sdk";
          rev = "16da0e55a346b3e8be3dfb0e32b4eef22cb19593"; # v0.4.0
          #, subdirs: [haskell]}
        };
        pgenie = builtins.fetchGit {
          url = "https://github.com/pgenie-io/pgenie";
          rev = "ba2561e76fdc841d67523a10e0ebfb3bf434550c";
          submodules = true;
        };
      };
    in {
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

      syntactic-class = self.callCabal2nix "syntactic-class" sources.syntactic-class {};
      relations = self.callCabal2nix "relations" sources.relations {};
      pgenie-gen = self.callCabal2nix "pgenie-gen" "${sources.pgenie-gen}/haskell" {};
      dhall-haskell = self.callCabal2nix "dhall-haskell" "${sources.dhall-haskell}/dhall" {};
      hasql-dev = self.callCabal2nix "hasql-dev" sources.hasql-dev {};
      pgenie = lib.dontCheck (self.callCabal2nix "pgenie" sources.pgenie {});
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
