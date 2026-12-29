{ pkgs, hyprland }:
hyprland.stdenv.mkDerivation {
  pname = "hyprmorph";
  version = "0-9b30a45";
  src = builtins.fetchGit {
    url = "https://github.com/WavJaby/hyprmorph";
    rev = "9b30a45c18491a3daa94cd0a87148607d20eb9f7";
  };
  nativeBuildInputs = [ pkgs.pkg-config ];
  buildInputs = [ hyprland ] ++ hyprland.buildInputs;
  dontConfigure = true;
  buildPhase = ''
    mkdir -p build
    echo stub > build/prep-worker
    $CXX -O3 -std=c++20 -fPIC -c readiness/readiness.cpp -o build/readiness.o
    $CXX -O2 -std=c++23 -fno-gnu-unique -fPIC -shared plugin/*.cpp prep/src/wire.cpp prep/src/types.cpp build/readiness.o -o build/hyprmorph.so \
      -DHOLD_HYPRUTILS_VERSION="\"$(pkg-config --modversion hyprutils)\"" -DPREP_WORKER_BIN='"build/prep-worker"' \
      $(pkg-config --cflags hyprland libdrm) $(pkg-config --libs glesv2 libdrm)
  '';
  installPhase = "install -Dm755 build/hyprmorph.so $out/lib/hyprmorph.so";
}
