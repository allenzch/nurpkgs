final: prev:
{
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyfinal: pyprev: {
      block2 = pyfinal.callPackage ./pkgs/block2 { };
      primme = pyfinal.callPackage ./pkgs/primme { };
      plum-dispatch = pyfinal.callPackage ./pkgs/plum-dispatch { };
    })
  ];
}
