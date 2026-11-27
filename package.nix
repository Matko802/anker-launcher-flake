{ appimageTools, fetchurl, lib, stdenv }:
let
  pname = "anker-launcher";
  version = "0.1.34";

  src = fetchurl {
    url = "https://ankergames.net/api/v1/launcher-files/v${version}/AnkerLauncher-${version}-x86_64.AppImage";
    hash = "sha256-/BRihXHzgbrheRHVxy+pAWrkJZPBysP75Drn/XLaMvw=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs = pkgs: [
    pkgs.stdenv.cc.cc.lib
  ];

  extraInstallCommands = ''
    install -m 444 -D "${appimageContents}/usr/share/applications/Anker Launcher.desktop" \
      $out/share/applications/anker-launcher.desktop
    substituteInPlace $out/share/applications/anker-launcher.desktop \
      --replace-fail 'Categories=' 'Categories=Game;'
    install -m 444 -D "${appimageContents}/usr/share/icons/hicolor/128x128/apps/anker-launcher.png" \
      $out/share/icons/hicolor/128x128/apps/anker-launcher.png
    install -m 444 -D "${appimageContents}/usr/share/icons/hicolor/256x256@2/apps/anker-launcher.png" \
      $out/share/icons/hicolor/256x256@2/apps/anker-launcher.png
    install -m 444 -D "${appimageContents}/usr/share/icons/hicolor/32x32/apps/anker-launcher.png" \
      $out/share/icons/hicolor/32x32/apps/anker-launcher.png
  '';

  meta = with lib; {
    description = "Anker Launcher — desktop client for AnkerGames, packaged from the official AppImage";
    longDescription = ''
      Anker Launcher is the official AnkerGames desktop client for browsing,
      downloading and managing games. This package wraps the upstream Tauri
      AppImage, so the bundled WebKitGTK runtime and helpers (aria2c,
      ludusavi) work out of the box.
    '';
    homepage = "https://ankergames.net/launcher";
    downloadPage = "https://ankergames.net/launcher";
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    mainProgram = "anker-launcher";
  };
}
