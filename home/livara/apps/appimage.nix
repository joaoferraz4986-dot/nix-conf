{ pkgs, ... }:
let
  firejailAppimage = pkgs.writeShellScriptBin "livara-firejail-appimage" ''
    set -Eeuo pipefail

    appimage="''${1:-}"
    shift || true
    if [ -z "$appimage" ]; then
      printf '%s\n' 'Usage: livara-firejail-appimage /path/to/app.AppImage [args...]' >&2
      exit 64
    fi
    if [ ! -f "$appimage" ]; then
      printf 'AppImage not found: %s\n' "$appimage" >&2
      exit 66
    fi

    # Grant +x only to the explicitly selected file when writable.
    if [ ! -x "$appimage" ]; then
      if [ -w "$appimage" ]; then
        chmod u+x "$appimage"
      else
        printf 'AppImage is not executable and is not writable: %s\n' "$appimage" >&2
        exit 126
      fi
    fi

    firejail_bin=/run/wrappers/bin/firejail
    [[ -x "$firejail_bin" ]] || {
      printf '%s\n' 'Firejail wrapper is unavailable: rebuild with programs.firejail.enable = true' >&2
      exit 69
    }

    # Run appimage-run inside Firejail without seccomp so bwrap can set up the FHS.
    exec "$firejail_bin" \
      --quiet \
      --noprofile \
      --net=none \
      --caps.drop=all \
      -- ${pkgs.appimage-run}/bin/appimage-run "$appimage" "$@"
  '';
in
{
  home.packages = [ firejailAppimage ];

  xdg.desktopEntries.firejail-appimage = {
    name = "Firejail AppImage";
    comment = "Run a selected AppImage with NixOS appimage-run inside Firejail";
    exec = "${firejailAppimage}/bin/livara-firejail-appimage %f";
    terminal = false;
    icon = "firejail-appimage";
    noDisplay = true;
    type = "Application";
    categories = [ "Utility" ];
    mimeType = [ "application/vnd.appimage" ];
  };

  xdg.dataFile."icons/hicolor/scalable/apps/firejail-appimage.svg".source =
    ../assets/firejail-appimage.svg;

  xdg.mimeApps.defaultApplications = {
    "application/vnd.appimage" = [ "firejail-appimage.desktop" ];
  };
}
