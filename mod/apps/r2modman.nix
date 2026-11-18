{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.apps.r2modman;
in
{
  options.apps.r2modman = {
    enable = lib.mkEnableOption "r2modman";
  };

  config = lib.mkIf cfg.enable {
    user.persist.directories = [ ".config/r2modmanPlus-local" ];

    environment.systemPackages = with pkgs; [
      r2modman
    ];
  };
}
