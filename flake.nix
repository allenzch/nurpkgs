{
  inputs.nixpkgs.url = "nixpkgs";

  outputs = { self, nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [
        "mkl"
      ];
      overlays = [ self.overlays.default ];
    };
  in {
    overlays.default = import ./overlay.nix;
    legacyPackages.${system} = pkgs;
    inherit (nixpkgs) lib;
  };
}
