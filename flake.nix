
{
  description = "Dylan's macOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
      ...
    }:
    let
      username = "dylan";
    in
    {
      darwinConfigurations.machine = nix-darwin.lib.darwinSystem {
        specialArgs = {
          inherit inputs username;
        };

        modules = [
          ./hosts/machine

          home-manager.darwinModules.home-manager

          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
	    home-manager.backupFileExtension = "backup";
            home-manager.extraSpecialArgs = {
              inherit inputs username;
            };

            home-manager.users.${username} =
              import ./modules/home;
          }
        ];
      };
    };
}

