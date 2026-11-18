{ lib, config, ... }:

let
  cfg = config.apps.tailscale;
in
{
  options.apps.tailscale = {
    enable = lib.mkEnableOption "Tailscale";
  };

  config = lib.mkIf cfg.enable {
    services.tailscale = {
      enable = true;

      extraSetFlags = [ ];
    };
  };
}
