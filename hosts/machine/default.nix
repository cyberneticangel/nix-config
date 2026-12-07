{ username, ... }:

{
  imports = [
    ../../modules/darwin/system.nix
    ../../modules/darwin/homebrew.nix
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  system.primaryUser = username;

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
  };

  networking = {
    hostName = "machine";
    localHostName = "machine";
    computerName = "machine";
  };

  system.stateVersion = 6;
}
