{ pkgs, username, ... }:

{
  imports = [
    ./zsh.nix
    ./starship.nix
    ./helix.nix
    ./tmux.nix
    ./ghostty.nix
    ./git.nix
    ./ssh.nix
    ./opencode.nix
    ./neovim.nix
  ];

  home.username = username;
  home.homeDirectory = "/Users/${username}";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    fastfetch
    ripgrep
    fd
    bat
    eza
    fzf
    btop
    jq
    tree
    gh
    nil
  ];
}
