{ mkDerivation, base, bytestring, fetchgit, hasql, hasql-mapping
, hasql-pool, hasql-transaction, lib, text, transformers
}:
mkDerivation {
  pname = "hasql-dev";
  version = "0";
  src = fetchgit {
    url = "https://github.com/nikita-volkov/hasql-dev";
    sha256 = "0czrlkfx5nmh1gsiqx8szr37q5pawg358xm5a2lg54xp3srlhb5i";
    rev = "76d8faaa706872e0fe9b1036aa011edd2eb9d0ed";
    fetchSubmodules = true;
  };
  libraryHaskellDepends = [
    base bytestring hasql hasql-mapping hasql-pool hasql-transaction
    text transformers
  ];
  homepage = "https://github.com/nikita-volkov/hasql-dev";
  description = "Edge of developments for \"hasql\"";
  license = lib.licenses.mit;
}
