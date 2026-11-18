{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.apps.renderdoc;
in
{
  options.apps.renderdoc = {
    enable = lib.mkEnableOption "renderdoc";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      renderdoc
    ];
  };
}
