{
  stdenv,
  fetchurl,
  zstd,
}:

let

  version = "0.2.1";

in
stdenv.mkDerivation {
  pname = "wawabook-bin";
  inherit version;

  src = fetchurl {
    url = "https://github.com/crabtw/wawabook/releases/download/v${version}/wawabook-v${version}-x86_64-unknown-linux-musl.tar.zst";
    hash = "sha256-iB3x05vqJ5ZS5ZamNDwtObWlPgvkHEw0Qv18r0V4Tcc=";
  };

  nativeBuildInputs = [ zstd ];

  dontConfigure = true;
  dontBuild = true;
  dontFixup = true;

  installPhase = ''
    install -D -m755 wawabook $out/bin/wawabook
  '';

  meta = {
    mainProgram = "wawabook";
  };
}
