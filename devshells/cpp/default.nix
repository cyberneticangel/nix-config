{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    clang-tools
    cmake
    ninja
    pkg-config
  ];
}
