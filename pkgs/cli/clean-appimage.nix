{ pkgs, ... }:

let
  clean-appimage-run = pkgs.writeShellScriptBin "appimage-run" ''
    unset GDK_PIXBUF_MODULE_FILE
    unset GIO_EXTRA_MODULES
    unset GTK_PATH
    unset QT_PLUGIN_PATH
    unset QML2_IMPORT_PATH
    unset QT_QPA_PLATFORMTHEME
    unset QT_STYLE_OVERRIDE
    unset NIXOS_OZONE_WL

    export GDK_BACKEND=x11
    export QT_QPA_PLATFORM=xcb

    exec ${pkgs.appimage-run}/bin/appimage-run "$@"
  '';
in
{
  environment.systemPackages = [ clean-appimage-run ];
}
