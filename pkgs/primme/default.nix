{ fetchPypi
, buildPythonPackage
, setuptools
, numpy
, wheel
, scipy
, lapack
, blas
}:
buildPythonPackage rec {
  pname = "primme";
  version = "3.2.3";

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-rcJBxBoBrb802ZdbLBT1g3TeAB+LFVpXNijpnBH2e0c=";
  };

  dependencies = [
    numpy
    scipy
    lapack
    blas
  ];

  pyproject = true;

  build-system = [
    setuptools
    numpy
    wheel
  ];
}
