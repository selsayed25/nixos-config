{
  stdenv, fetchurl, dpkg, autoPatchelfHook, wrapGAppsHook3, webkitgtk_4_1, gtk3, libsoup_3, dbus, glib-networking, libx11, libxi,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "ebb";
  version = "1.9.2";

  src = fetchurl {
    url = "https://github.com/shreerammodi/ebb/releases/download/v${finalAttrs.version}/ebb_${finalAttrs.version}_amd64.deb";
    hash = "sha256-GKcTs3v1biNoLTrGN2QZVzFhUghWYIjAiKvZXPcxrCY=";
  };

  nativeBuildInputs = [ dpkg autoPatchelfHook wrapGAppsHook3 ];

  buildInputs = [ webkitgtk_4_1 gtk3 libsoup_3 dbus glib-networking stdenv.cc.cc.lib ];

  runtimeDependencies = [ libx11 libxi ];

  unpackPhase = "dpkg -X $src .";

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r usr/* $out/
    runHook postInstall
  '';

  meta.mainProgram = "ebb";
  meta.platforms = [ "x86_64-linux" ];
})
