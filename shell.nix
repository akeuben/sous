{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  packages = with pkgs; [
    nodejs_22
    pnpm
    jdk25
    gradle
    rustc
    cargo
    rustfmt
    clippy
    xz
  ];
}
