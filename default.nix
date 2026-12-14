# default.nix

{ pkgs ? import <nixpkgs> {} }:

# Bash script wrapped so its dependencies come from the store, not from global packages.
pkgs.runCommand "magshot" {
  nativeBuildInputs = [ pkgs.makeWrapper ];
} ''
  mkdir -p $out/bin
  cp ${./magshot.sh} $out/bin/magshot
  chmod +x $out/bin/magshot
  wrapProgram $out/bin/magshot \
    --prefix PATH : ${pkgs.lib.makeBinPath (with pkgs; [ bash coreutils wl-clipboard kdePackages.spectacle ])}
''
