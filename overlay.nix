self: super:
{
  python3 = super.python3.override {
    self = self.python3;
    packageOverrides = final: prev: {
      block2 = final.callPackage ./pkgs/block2 { };
      primme = final.callPackage ./pkgs/primme { };
      plum-dispatch = final.callPackage ./pkgs/plum-dispatch { };
    };
  };
}
