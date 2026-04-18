{ mkDerivation, aeson, algebraic-path, attoparsec, autoexporter
, base, bytestring, containers, data-has, dhall, directory
, fetchgit, foldl, fx, hashable, hasql, hasql-dev, hasql-mapping
, hasql-pool, hasql-th, hspec, hspec-discover, lawful-conversions
, lib, megaparsec, monad-parallel, mtl, optparse-applicative
, pgenie-gen, postgresql-libpq, postgresql-syntax, profunctors
, QuickCheck, quickcheck-instances, relations, resourcet
, syntactic-class, testcontainers, testcontainers-postgresql, text
, text-builder, text-builder-lawful-conversions, time, transformers
, tuple, uuid, vector, vector-instances, witherable
, yaml-unscrambler
}:
mkDerivation {
  pname = "pgenie";
  version = "0";
  src = fetchgit {
    url = "https://github.com/pgenie-io/pgenie";
    sha256 = "1wl39ahn5cqxsvqynj1yh6zhbvb075gm3i628zpafz995s1x2p42";
    rev = "ba2561e76fdc841d67523a10e0ebfb3bf434550c";
    fetchSubmodules = true;
  };
  isLibrary = false;
  isExecutable = true;
  libraryHaskellDepends = [
    aeson algebraic-path attoparsec base bytestring containers data-has
    dhall directory foldl fx hashable hasql hasql-dev hasql-mapping
    hasql-pool hasql-th lawful-conversions megaparsec monad-parallel
    mtl optparse-applicative pgenie-gen postgresql-libpq
    postgresql-syntax profunctors QuickCheck quickcheck-instances
    relations resourcet syntactic-class testcontainers
    testcontainers-postgresql text text-builder
    text-builder-lawful-conversions time transformers tuple uuid vector
    vector-instances witherable yaml-unscrambler
  ];
  libraryToolDepends = [ autoexporter ];
  executableHaskellDepends = [ base text ];
  testHaskellDepends = [
    aeson fx hspec megaparsec pgenie-gen QuickCheck text text-builder
  ];
  testToolDepends = [ hspec-discover ];
  doHaddock = false;
  homepage = "https://github.com/nikita-volkov/pgenie";
  description = "Type-safe PostgreSQL client code generator";
  license = lib.licenses.gpl3Plus;
  mainProgram = "pgn";
}
