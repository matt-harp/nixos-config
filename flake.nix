{
  description = "System configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    impermanence = {
      url = "github:Nix-community/impermanence";
    };

    systems = {
      url = "github:nix-systems/x86_64-linux";
    };

    niri = {
      url = "github:sodiboo/niri-flake";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-shell = {
      url = "github:duxlabs-dev/dux-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    raddebugger = {
      url = "github:EpicGames/raddebugger";
      flake = false;
    };

    nnd = {
      url = "github:al13n321/nnd";
      flake = false;
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      self,
      ...
    }:
    let
      username = "matt";
      system = "x86_64-linux";
    in
    {
      nixosConfigurations = {
        atlas = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ ./hosts/atlas ];
          specialArgs = {
            host = "atlas";
            inherit self inputs username;
          };
        };
        hermes = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ ./hosts/hermes ];
          specialArgs = {
            host = "hermes";
            inherit self inputs username;
          };
        };
      };
    };
}
