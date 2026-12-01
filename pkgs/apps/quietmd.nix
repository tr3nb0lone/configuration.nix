{
  pkgs,
  fetchurl,
  makeDesktopItem,
}:

let
  pname = "quiet-md";
  version = "0.2.0";

  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "Quiet MD";
    genericName = "Quiet MD";
    exec = pname;
    categories = [
      "Office"
      "Network"
    ];
  };

  src = fetchurl {
    url = "https://github.com/s1dashu/quiet-md/releases/download/v${version}/quiet-md-${version}-x86_64.AppImage";
    hash = "sha256-8YNpohkFfCPqfg7dxXCFDOre0Broh62rXWsEsGyymms=";
  };

in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${desktopItem}/share/applications/${pname}.desktop \
      $out/share/applications/${pname}.desktop
  '';
}
