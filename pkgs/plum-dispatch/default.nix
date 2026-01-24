{ fetchPypi
, buildPythonPackage
, beartype
, typing-extensions
, rich
, hatchling
, hatch-vcs
}:

buildPythonPackage rec {
  pname = "plum-dispatch";

  version = "2.6.1";

  src = fetchPypi {
    pname = "plum_dispatch";
    inherit version;
    sha256 = "sha256-BdFPMb8qyFUNd0JCbVxaP6Uy2O18wS/9aVxLRSz/vfo=";
  };

  dependencies = [
    beartype
    typing-extensions
    rich
  ];

  build-system = [
    hatchling
    hatch-vcs
  ];

  pyproject = true;
}
