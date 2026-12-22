{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    clang-tools
    gnumake
    pkg-config
  ];
}
