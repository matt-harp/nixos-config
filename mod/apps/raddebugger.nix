{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.apps.raddebugger;

  raddebugger = pkgs.stdenv.mkDerivation {
    pname = "raddebugger";
    version = "git";

    src = inputs.raddebugger;

    nativeBuildInputs = [ pkgs.pkg-config ];

    buildInputs = [
      pkgs.freetype
      pkgs.xorg.libX11
      pkgs.xorg.libXext
      pkgs.xorg.libXfixes
      pkgs.xorg.libXrandr
      # libGL (libglvnd) also provides the `egl` pkg-config module used by build.sh
      pkgs.libGL
    ];

    buildPhase = ''
      runHook preBuild
      chmod -R u+w .
      bash build.sh gcc release raddbg
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall
      install -Dm755 build/raddbg "$out/bin/raddbg"
      ln -s raddbg "$out/bin/raddebugger"
      install -Dm644 ${raddebuggerDesktopItem}/share/applications/raddebugger.desktop "$out/share/applications/raddebugger.desktop"
      install -Dm644 data/logo.png "$out/share/icons/hicolor/256x256/apps/raddebugger.png"
      runHook postInstall
    '';

    meta = {
      description = "A native, user-mode, multi-process, graphical debugger";
      homepage = "https://github.com/EpicGames/raddebugger";
      license = lib.licenses.mit;
      mainProgram = "raddbg";
      platforms = [ "x86_64-linux" ];
    };
  };

  raddebuggerDesktopItem = pkgs.makeDesktopItem {
    name = "raddebugger";
    exec = "raddbg";
    icon = "raddebugger";
    desktopName = "RAD Debugger";
    genericName = "Graphical Debugger";
    comment = "A native, user-mode, multi-process, graphical debugger";
    categories = [ "Development" "Debugger" ];
  };
in
{
  options.apps.raddebugger = {
    enable = lib.mkEnableOption "RAD Debugger";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ raddebugger ];
  };
}
