{
  pkgs,
  config,
  lib,
  inputs,
  username,
  host,
  ...
}:
let
  inherit (builtins) attrValues;
  mergedAttrs = lib.mkOptionType {
    name = "mergedAttrs";
    merge = _: lib.getValues;
  };
in
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  options.user.homeConfig = lib.mkOption {
    description = "Alias for `home-manager.users.\${username}`";
    type = lib.mkOptionType {
      name = "home-manager module";
      check = _: true;
      merge =
        loc:
        map (def: {
          _file = def.file;
          imports = [ def.value ];
        });
    };
  };

  options.user.desktopShell = lib.mkOption {
    description = "Desktop shell";
    type = lib.types.enum [
      "waybar"
      "dux"
    ];
    default = "waybar";
  };

  config = {
    programs.niri.enable = true; # TODO move from here!!!

    # Persist dux-shell configuration and session state across impermanence-managed reboots.
    user.persist.directories = lib.mkIf (config.user.desktopShell == "dux") [
      ".config/dms"
      ".local/state/dms"
    ];

    home-manager = {
      useUserPackages = true;
      useGlobalPkgs = true;
      backupFileExtension = "bak";
      extraSpecialArgs = {
        inherit inputs username host;
        desktopShell = config.user.desktopShell;
      };
      users.${username} = {
        imports = [
          ../../home
        ]
        ++ config.user.homeConfig;
        home.username = "${username}";
        home.homeDirectory = "/home/${username}";
        home.stateVersion = "25.11";
        programs.home-manager.enable = true;
      };
    };

    users.users.${username} = {
      isNormalUser = true;
      description = "${username}";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      shell = pkgs.bash;
    };

    nix.settings.allowed-users = [ "${username}" ];
  };
}
