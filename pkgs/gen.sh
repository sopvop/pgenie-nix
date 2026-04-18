#/usr/bin/env bash
set -e -o pipefail

PACKAGES=(
  "aeson-optics-1.2.1"
  "algebraic-path-0.1.0.1"
  "dhall-json-1.7.12"
  "fx-0.11.1"
  "hasql-1.10.3"
  "hasql-mapping-0.1"
  "hasql-pool-1.4.2"
  "hasql-th-0.5"
  "hasql-transaction-1.2.2"
  "lawful-conversions-0.4.0"
  "postgresql-binary-0.15.0.1"
  "testcontainers-0.5.2.0"
  "testcontainers-postgresql-0.2.0.1"
  "text-builder-lawful-conversions-0.1.4.1"
  "text-builder-time-0.1"
  "postgresql-syntax-0.4.3.1"
)

for pkg in "${PACKAGES[@]}"; do
  basename=$(echo "$pkg" | sed -E 's/-[0-9]+(\.[0-9]+)*$//')
  echo "Generating $pkg"
  cabal2nix --no-check "cabal://${pkg}" > "${basename}.nix"
done

cabal2nix --subpath "dhall" --revision "c3264e5ed34566b66badb301211847ac4f78e697" "https://github.com/nikita-volkov/dhall-haskell" > dhall.nix

cabal2nix --revision "76d8faaa706872e0fe9b1036aa011edd2eb9d0ed" "https://github.com/nikita-volkov/hasql-dev" > hasql-dev.nix
cabal2nix --revision "fac9e0445677a6493f1954f491921c5a7442cd58" "https://github.com/nikita-volkov/relations" > relations.nix
cabal2nix --revision "b74373863e8bb0ef9877e0cd8dad5a3128d31818" "https://github.com/nikita-volkov/syntactic-class" > syntactic-class.nix

cabal2nix  --subpath haskell  --revision "16da0e55a346b3e8be3dfb0e32b4eef22cb19593" "https://github.com/pgenie-io/gen-sdk" > pgenie-gen.nix

cabal2nix --revision "ba2561e76fdc841d67523a10e0ebfb3bf434550c" "https://github.com/pgenie-io/pgenie" > pgenie.nix

