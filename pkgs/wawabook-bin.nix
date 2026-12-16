{
  stdenv,
  fetchurl,
  zstd,
}:

let

  version = "0.2.0";

in
stdenv.mkDerivation {
  pname = "wawabook-bin";
  inherit version;

  src = fetchurl {
    url = "https://github.com/crabtw/wawabook/releases/download/v${version}/wawabook-v${version}-x86_64-unknown-linux-musl.tar.zst";
    hash = "sha256-nRAr3IqHls02D9bEIB9jSRtzQmErXQczlaKSX8bb4bo=";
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
