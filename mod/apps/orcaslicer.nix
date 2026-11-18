{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.apps.orcaslicer;
in
{
  options.apps.orcaslicer = {
    enable = lib.mkEnableOption "OrcaSlicer";
  };

  config = lib.mkIf cfg.enable {
    user.persist.directories = [
      ".local/share/orca-slicer"
      ".config/OrcaSlicer"
      ".cache/orca-slicer"
    ];

    environment.systemPackages = [
      pkgs.orca-slicer
    ];
  };
}
