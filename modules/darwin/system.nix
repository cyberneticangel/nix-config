{ pkgs, ... }:

{
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    vim
    nixfmt
  ];

  programs.zsh.enable = true;

  time.timeZone = "Europe/Berlin";
}
