{ mkDerivation, attoparsec, attoparsec-data, base, bytestring
, fetchgit, hspec, hspec-discover, lib, QuickCheck
, quickcheck-instances, rerebase, text, text-builder
, text-builder-time, time, transformers, uuid
}:
mkDerivation {
  pname = "syntactic-class";
  version = "0";
  src = fetchgit {
    url = "https://github.com/nikita-volkov/syntactic-class";
    sha256 = "0mr885yx6nhiav76pi6ph6g2qfdsm4i2xh7lxxvp0nr3zlqgk9j3";
    rev = "b74373863e8bb0ef9877e0cd8dad5a3128d31818";
    fetchSubmodules = true;
  };
  libraryHaskellDepends = [
    attoparsec attoparsec-data base bytestring QuickCheck text
    text-builder text-builder-time time transformers uuid
  ];
  testHaskellDepends = [
    hspec QuickCheck quickcheck-instances rerebase
  ];
  testToolDepends = [ hspec-discover ];
  homepage = "https://github.com/nikita-volkov/syntactic-class";
  description = "Lawful typeclass for canonical formatting and parsing";
  license = lib.licenses.mit;
}
