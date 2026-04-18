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
)

for pkg in "${PACKAGES[@]}"; do
  basename=$(echo "$pkg" | sed -E 's/-[0-9]+(\.[0-9]+)*$//')
  echo "Generating $pkg"
  cabal2nix --no-check "cabal://${pkg}" > "${basename}.nix"
done
