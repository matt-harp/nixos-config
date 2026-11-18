{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.apps.nnd;

  nnd = pkgs.rustPlatform.buildRustPackage {
    pname = "nnd";
    version = "0.80.0";

    src = inputs.nnd;

    cargoHash = "sha256-p3BbXKrTo3ggNGXorVwhANcm6NRzik69jHwn7cM5S1s=";

    meta = {
      description = "A fast handmade TUI-based debugger for Linux";
      homepage = "https://github.com/al13n321/nnd";
      license = lib.licenses.asl20;
      mainProgram = "nnd";
      platforms = [ "x86_64-linux" ];
    };
  };
in
{
  options.apps.nnd = {
    enable = lib.mkEnableOption "nnd";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ nnd ];
  };
}
