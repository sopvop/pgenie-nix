{ mkDerivation, aeson, algebraic-path, base, bytestring, cases
, containers, data-has, dhall, dhall-json, either, fetchgit
, hashable, hspec, lawful-conversions, lib, mtl, prettyprinter
, profunctors, QuickCheck, quickcheck-instances, rerebase
, template-haskell, text, text-builder
, text-builder-lawful-conversions, time, tuple, uuid, vector
, vector-instances, witherable
}:
mkDerivation {
  pname = "pgenie-gen";
  version = "0";
  src = fetchgit {
    url = "https://github.com/pgenie-io/gen-sdk";
    sha256 = "1d7mn7hkbwfail131g3hhzlx7vdyjf1bklxfmqz5dmpl5skg6700";
    rev = "16da0e55a346b3e8be3dfb0e32b4eef22cb19593";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/haskell; echo source root reset to $sourceRoot";
  libraryHaskellDepends = [
    aeson algebraic-path base bytestring cases containers data-has
    dhall dhall-json hashable lawful-conversions mtl prettyprinter
    profunctors QuickCheck quickcheck-instances template-haskell text
    text-builder text-builder-lawful-conversions time tuple uuid vector
    vector-instances witherable
  ];
  testHaskellDepends = [ aeson dhall either hspec rerebase ];
  doHaddock = false;
  homepage = "https://github.com/nikita-volkov/pgenie-gen";
  description = "SDK";
  license = "unknown";
}
