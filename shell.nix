{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
    nativeBuildInputs = with pkgs; [
        nodejs
            pnpm
            openjdk25
            gradle
    ];

    buildInputs = with pkgs; [
        xz
    ];

    LD_LIBRARY_PATH = with pkgs; lib.makeLibraryPath [
        xz
    ];
}
