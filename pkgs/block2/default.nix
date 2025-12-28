{ fetchFromGitHub
, buildPythonPackage
, cmake
, mkl
, psutil
, numpy
, scipy
, pybind11
, setuptools
}:

buildPythonPackage rec {
  pname = "block2";

  version = "p0.5.4rc11";

  src = fetchFromGitHub {
    owner = "block-hczhai";
    repo = "block2-preview";
    tag = "p0.5.4rc11";
    hash = "sha256-+eJpUPIbe8gTQ5AS862/HqnQbTDUWBFcasrplnbxb3Q=";
  };

  dontUseCmakeConfigure = true;

  dontCheckRuntimeDeps = true;

  preConfigure = ''
    export MKLROOT=${mkl}
    export CMAKE_BUILD_PARALLEL_LEVEL=''${NIX_BUILD_CORES:-1}
    sed -i 's/--jobs=2//g' setup.py
  '';

  dependencies = [
    numpy
    scipy
    psutil
  ];

  build-system = [
    cmake
    pybind11
    setuptools
  ];

  pyproject = true;
}
