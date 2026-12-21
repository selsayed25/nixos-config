{ appimageTools, fetchurl }:

let
  pname = "cardmirror";
  version = "1.21.1";

  src = fetchurl {
    url = "https://github.com/ant981228/cardmirror/releases/download/v${version}/cardmirror-${version}.AppImage";
    hash = "sha256-61bP318pgxP0+tWJPHApoA68VOFi8mKs+aifmMIJLhQ=";
  };

  contents = appimageTools.extract { inherit pname version src; };

in appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${contents}/cardmirror.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/cardmirror.desktop \
    --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=cardmirror'
    cp -r ${contents}/usr/share $out/
  '';

  meta.mainProgram = "cardmirror";
  meta.platforms = [ "x86_64-linux" ];
}
