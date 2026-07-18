{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/pull/537158/head";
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
        "aarch64-darwin"
      ];
    in
    {
      # packages = eachSystem (
      #   system: with nixpkgs.legacyPackages.${system}; {
      #   }
      # );
      devShells = eachSystem (
        system:
        with nixpkgs.legacyPackages.${system};
        let
          pkgsXtensa = import nixpkgs {
            localSystem.system = system;
            crossSystem = {
              config = "xtensa-esp-elf";
              libc = "picolibc";
            };
          };
        in
        {
          default = mkShell {
            hardeningDisable = [ "format" ];
            nativeBuildInputs = [
              esptool
              meson
              cmake
              ninja
              flex
              bison
              # pkgsXtensa.buildPackages.rustc
              pkgsXtensa.buildPackages.gcc
              pkgsXtensa.buildPackages.binutils
            ];

            buildInputs = [
              pkgsXtensa.picolibc
            ];
          };
        }
      );
    };
}
