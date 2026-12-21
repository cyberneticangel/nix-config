{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim

    # LazyVim dependencies
    git
    lazygit
    ripgrep
    fd
    fzf
    curl
    wget
    unzip
    gnutar
    gnumake
    tree-sitter
    nodejs

    # Lua development
    lua-language-server
    stylua

    # Nix development
    nil
    nixfmt
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs.zsh.shellAliases = {
    vi = "nvim";
    vim = "nvim";
  };
}
