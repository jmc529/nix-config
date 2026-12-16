{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  kdePackages,
}:

stdenv.mkDerivation {
  pname = "plasma6-applet-eventcalendar";
  version = "1.0.7";

  src = fetchFromGitHub {
    owner = "lenonk";
    repo = "plasma6-applet-eventcalendar";
    rev = "6b17359a9a141aa520cceb8f7f902f4a5aa8d6ad";
    hash = "sha256-y/1g+mb+JguURg3YbcK5MAtfjC9AKdremZ+9PnpOhM8=";
  };

  nativeBuildInputs = [
    cmake
    kdePackages.extra-cmake-modules
    kdePackages.wrapQtAppsHook
  ];

  buildInputs = [
    kdePackages.qtbase
    kdePackages.qtnetworkauth # for the browser-based Google login helper
    kdePackages.libplasma
  ];

  meta = {
    description = "Event Calendar widget for Plasma 6";
    homepage = "https://github.com/lenonk/plasma6-applet-eventcalendar";
    platforms = lib.platforms.linux;
  };
}
