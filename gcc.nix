{ lib, fetchFromGitHub, stdenv, flex, bison, texinfo, perl, gmp, libmpc, mpfr, zlib }:

stdenv.mkDerivation {
    pname = "libgccjit-rust";
    version = "master";

    src = fetchFromGitHub {
      owner = "rust-lang";
      repo = "gcc";
      rev = "6f155cc3f5a2dff33afe6cc3ed6c2e0e605ae6a3"; 
      hash = lib.fakeHash;
    };

    nativeBuildInputs = [
      flex
      bison
      texinfo
      perl
    ];

    buildInputs = [
      gmp
      libmpc
      mpfr
      zlib
    ];

    configureFlags = [
      "--enable-host-shared"
      "--enable-languages=jit"
      "--enable-checking=release"
      "--disable-bootstrap"
      "--disable-multilib"
    ];

    preConfigure = ''
      mkdir objdir
      cd objdir
      configureScript=../configure
    '';

    enableParallelBuilding = true;
  }
