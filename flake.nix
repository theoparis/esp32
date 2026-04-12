{
  inputs = {
    # nixpkgs.url = "github:tinted-software/nixpkgs/push-zswqrrypmwym";
    nixpkgs.url = "git+file:../nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }:
    let
      eachSystem = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      packages = eachSystem (
        system: with nixpkgs.legacyPackages.${system}; {
        }
      );
      devShells = eachSystem (
        system: with nixpkgs.legacyPackages.${system}; {
          default = mkShell {
            hardeningDisable = [ "format" ];
            nativeBuildInputs = [
              esptool
              cargo
              meson
              ninja
              cargo
              flex
              bison
            ];
          };
        }
      );
    };
}
