{ mkDerivation, base, bytestring, containers, fetchgit, hashable
, lib, text, time, unordered-containers
}:
mkDerivation {
  pname = "relations";
  version = "0";
  src = fetchgit {
    url = "https://github.com/nikita-volkov/relations";
    sha256 = "1h0sjapf7494jmbqyc2973sqrikn6wphaq67lf3qlq37k1j9brj2";
    rev = "fac9e0445677a6493f1954f491921c5a7442cd58";
    fetchSubmodules = true;
  };
  libraryHaskellDepends = [
    base bytestring containers hashable text time unordered-containers
  ];
  homepage = "https://github.com/nikita-volkov/relations";
  description = "Lawful relations between data types";
  license = lib.licenses.mit;
}
